# Lifex-AI — Gemini Live Accessibility Handoff Checkpoint
## CHECKPOINT ID
GEMINI-LIVE-ACCESSIBILITY-HANDOFF-2026-12-29

## Purpose
Resume the work from this exact point in a future ChatGPT/AI session without repeating discovery or assuming implementation has already happened.

## Repository
- Repository: `g0955531388-collab/Lifex-AI-source`
- Base branch inspected: `main`
- Checkpoint branch: `checkpoint/gemini-live-accessibility-handoff-2026-12-29`
- Checkpoint date: 2026-12-29
- This checkpoint records findings and requirements. It does NOT implement Gemini Live and does NOT claim the feature is complete.

## User's exact goal
Connect the lower/secondary **cloud visual assistant** action in Lifex-AI's blind-accessibility camera interface to the official Gemini Live real-time session capability.

Expected experience:
1. User activates the cloud visual assistant.
2. The app obtains explicit camera and microphone permissions with clear spoken disclosure.
3. Camera frames are streamed continuously (not one still image every several seconds) to a real Gemini Live session.
4. User can ask natural questions about the surrounding scene and objects.
5. Responses are returned audibly inside Lifex-AI, with natural turn-taking and interruption where supported.
6. The experience must be operable without relying on the display after setup; support TalkBack/accessibility navigation and voice commands. Do not assume a broken screen automatically enables hands-free operation.
7. The app must announce connection, permission, network, and session failures audibly.
8. The tool is supplementary and must never claim to guarantee road-crossing or personal safety; retain the white-cane/guide-dog and situational-awareness disclaimer.

## Verified findings from the inspected `main` files
### Existing camera screen is not Gemini Live
File: `Lifex-AI/lifex_ai/lib/screens/live_sight_screen.dart`
- Uses Flutter `camera` CameraController.
- Opens camera only after an on-screen consent dialog.
- Takes a still photo via `takePicture()`.
- Runs a Timer every 7 seconds and processes one still image per pulse.
- Passes bytes to `AssistiveVisionEngine.instance.process(... sceneDescription ...)`.
- Speaks the returned text through `VoiceEngine.instance.speak()`.
- Screen copy says the camera runs only while this page remains open.
- No Gemini Live session or continuous image stream is implemented in this file.

### Existing vision abstractions
File: `Lifex-AI/lifex_ai/lib/features/accessibility/assistive_vision_engine.dart`
- Registry-based handler for scene description, obstacle detection, text/currency, and personalized recognition.
- Accepts a single image/frame input and returns a spoken Arabic result.
- This is an abstraction, not a Gemini Live transport.

File: `Lifex-AI/lifex_ai/lib/features/accessibility/live_sight_conductor.dart`
- Decides what to speak after a frame.
- Explicitly reports missing vision engine rather than inventing scene contents.
- Does not stream to a cloud model.

File: `Lifex-AI/lifex_ai/lib/features/accessibility/scene_description_engine.dart`
- Defines an abstract `SceneDescriptionModel.describeScene(List<int>)`.
- No concrete Gemini Live implementation is established by this file.

File: `Lifex-AI/lifex_ai/lib/features/vision/smart_vision_engine.dart`
- Routes single-image medical/vision tasks.
- Not a live video transport.

### Dependencies and voice
File: `Lifex-AI/lifex_ai/pubspec.yaml`
- Includes `camera: ^0.10.6`, `permission_handler: ^11.3.1`, `speech_to_text: ^6.6.2`, and `flutter_tts: ^4.0.2`.
- No Gemini Live-specific SDK dependency was present in this inspected pubspec.
- Existing device speech-to-text and text-to-speech initialization appears in `main.dart`, but this alone does not establish bidirectional Gemini Live audio.

## Important verification boundary
The files above were inspected on `main`. This was a targeted inspection, not yet a complete audit of every file, every branch, Android manifest/service configuration, or the exact UI callback for the two vertical buttons. Do not claim the entire repository has been exhaustively searched.
Before implementation, complete these checks:
- Find the actual widget and callback for the upper “local visual assistant” and lower “cloud connection/cloud visual assistant” buttons.
- Trace camera ownership and any existing LiveSight/CameraPackageFeed abstraction; do not create a competing camera controller if a shared camera owner exists.
- Search all branches and all project files for Gemini, Live API, WebSocket, realtime/bidi, audio streaming, camera frame stream, and API-key handling.
- Inspect AndroidManifest permissions, foreground service declarations, lifecycle/background restrictions, and TalkBack/voice-control behavior.
- Inspect the complete VoiceEngine API and current speech-to-text/TTS adapters before designing turn-taking.

## Required architecture / acceptance criteria
- Use the official Gemini Live API (or a currently supported official SDK/transport) with a real bidirectional live session; verify model and API availability against current official Google documentation at implementation time.
- Camera frames must be sampled/encoded and sent continuously at a controlled rate/resolution with backpressure; never queue unbounded frames.
- Support user audio input and audible model output if the selected Live model/API supports it. If using separate speech recognition/TTS instead, document that it is not native Gemini Live audio and do not market it as equivalent.
- Preserve a single camera owner and release resources cleanly on stop, route changes, app pause, and errors.
- Implement explicit start/stop, mute, reconnect, timeout, and network-loss behavior.
- Provide spoken onboarding/status/error messages and accessibility semantics for all controls.
- Do not place long-lived Gemini API secrets in the mobile client. Use an appropriately secured backend/ephemeral session credential pattern according to official API guidance.
- Add tests for frame throttling/backpressure, session lifecycle, permission denial, reconnect, and spoken state transitions.
- Do not state that it is as capable as the consumer Gemini app; model/API capabilities and latency must be measured and accurately described.

## Safety and privacy
- Ask for clear, purpose-specific user consent before camera/microphone capture and cloud transmission.
- Clearly announce when camera/microphone streaming is active and provide a reliable spoken stop command/control.
- Avoid storing frames/audio unless separately consented and necessary.
- Treat object/scene descriptions as assistive information, not guaranteed hazard detection or navigation assurance.

## Change policy for continuation
- Keep work on this checkpoint branch; do not modify `main`.
- Make minimal, reviewable commits.
- Do not overwrite APKs, publish releases, merge, or push unrelated changes.
- After each implementation stage, run formatter, analyzer, and relevant tests; report exact commands and results.
- If a required API, credential, or backend component is unavailable, stop at a clear integration boundary and report it rather than fabricating success.

## Next action
Resume by completing the repository-wide and branch-wide audit listed above, identify the exact lower cloud-button callback and camera owner, then propose a minimal implementation plan. Only after that, implement the verified missing pieces on this branch.
