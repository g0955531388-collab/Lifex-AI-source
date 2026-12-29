# Lifex-AI architecture audit — Gemini Live preparation

Created: 2026-12-29
Audited ref: `checkpoint/gemini-live-accessibility-handoff-2026-12-29`
Audit type: read-only inspection of checked-in GitHub source.
Important: this is not an audit of the user's unuploaded local working tree.

## Findings from inspected files

### 1. Camera screen

File: `Lifex-AI/lifex_ai/lib/screens/live_sight_screen.dart`

- The screen asks for an in-screen camera consent and then requests Android camera permission.
- The `CameraController` is initialized with `enableAudio: false`; this screen does not capture microphone audio.
- A `Timer.periodic` triggers a pulse every seven seconds.
- Each pulse calls `takePicture()`, reads the still image bytes, and submits those bytes to `AssistiveVisionEngine.instance.process(...)`.
- This is periodic still-image capture, not a continuous camera stream to Gemini Live.
- The consent dialog currently tells the user that images are not sent to a server. Connecting a cloud model would make that wording inaccurate and require a separately approved privacy/consent change.
- The existing screen's `dispose()` cancels the timer and disposes the camera controller.

### 2. Assistive vision pipeline

File: `Lifex-AI/lifex_ai/lib/features/accessibility/assistive_vision_engine.dart`

- This is a handler registry/dispatcher for assistive vision feature types.
- The inspected code does not itself establish a Gemini Live session or a WebSocket/WebRTC connection.

File: `Lifex-AI/lifex_ai/lib/features/accessibility/scene_description_engine.dart`

- This defines an injected `SceneDescriptionModel` abstraction and sends image bytes to that model.
- The abstraction alone does not identify the concrete model implementation or prove that a cloud/Gemini implementation is registered.

File: `Lifex-AI/lifex_ai/lib/features/accessibility/live_sight_conductor.dart`

- This coordinates whether a pulse should be spoken and handles missing camera/frame/vision states.
- It is not a Live API transport or session manager.

### 3. Voice pipeline

File: `Lifex-AI/lifex_ai/lib/features/voice/voice_engine.dart`

- `VoiceEngine` is a dispatcher that binds listening, stop-listening, and TTS implementations.
- The inspected file does not implement raw microphone streaming to Gemini Live.
- It explicitly reports an unbound implementation instead of pretending speech is available.
- Its privacy comments require explicit user permission and separate consent before audio is stored or sent to a server.

### 4. Cloud backend

File: `Lifex-AI/lifex_ai/lib/services/cloud/cloud_backend_client.dart`

- The file describes a thin HTTP client for a Lifex-AI backend.
- Its own header says no real backend URL is currently configured; `baseUrl` is supplied from outside and the example URL is not a working service.
- The inspected client implements entity sync GET/POST calls, not Gemini Live session creation, token minting, WebSocket proxying, or WebRTC negotiation.

### 5. Project dependencies

File: `Lifex-AI/lifex_ai/pubspec.yaml`

- The checked-in dependency list includes camera, permission_handler, speech_to_text, flutter_tts, and http.
- No Google Gen AI SDK is declared in this checked-in file.
- Do not add dependencies to this pre-existing file without the user's explicit approval.

## Integration implications

A real Gemini Live feature cannot honestly be enabled by merely adding a new Dart helper file and claiming the existing camera button is connected.

At least these boundaries must be resolved:

1. Which Google product is being used: Gemini Developer API or Vertex AI.
2. Which currently supported Live API/model and transport are available to the user's account and deployment region.
3. How the backend securely creates short-lived client credentials or mediates the session. No permanent API key may be embedded in Flutter.
4. How explicit consent explains that camera frames and, if enabled, microphone audio will leave the device.
5. How the existing camera ownership and audio lifecycle are coordinated without double-opening the camera or microphone.
6. How stop, pause, interruption, app backgrounding, permission denial, reconnect, and disposal behave.
7. Whether a separately installable APK is required. A different APK filename does not prevent Android from updating an installed app with the same application ID.

## Approval boundary

The following are pre-existing files and must remain unchanged unless the user approves a specific minimal diff:

- `lib/screens/live_sight_screen.dart`
- `lib/features/accessibility/assistive_vision_engine.dart`
- `lib/features/accessibility/live_sight_conductor.dart`
- `lib/features/accessibility/scene_description_engine.dart`
- `lib/features/voice/voice_engine.dart`
- `lib/services/cloud/cloud_backend_client.dart`
- `pubspec.yaml`
- Android manifest and Gradle files
- Existing workflow files

A separate new screen/service can be prototyped in isolation, but the existing UI cannot invoke it without a pre-existing entry point being changed or an approved alternative integration mechanism.

## Audit conclusion

The checked-in source provides useful camera, vision-dispatch, voice-dispatch, and cloud-sync abstractions. It does not, in the inspected files, provide a confirmed Gemini Live runtime or a configured Live backend. The current camera screen uses seven-second still captures and has microphone capture disabled.

No application source was changed during this audit. No tests or build were run. No Gemini Live implementation is claimed.
