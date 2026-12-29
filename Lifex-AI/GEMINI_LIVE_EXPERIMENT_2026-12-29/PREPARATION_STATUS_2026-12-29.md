# Repository preparation status — 2026-12-29

Created: 2026-12-29
Branch: `checkpoint/gemini-live-accessibility-handoff-2026-12-29`
Scope: new experiment files only.

## Current verified state

- The experiment directory contains `MASTER.md`; this preparation adds only new files in this same dated directory.
- The last verified checkpoint commit before this preparation was `51fb2cda90f1bee8ac9f7ec0d20dfd538629c8d3`.
- The Flutter project on this checkpoint reports Dart SDK constraint `>=3.0.0 <4.0.0`, and its checked-in `pubspec.yaml` currently lists camera, permissions, speech-to-text, and TTS packages. It does not declare a Gemini SDK.
- The existing Android workflow is a build/test workflow for the checked-in source; it is not evidence that Gemini Live has been implemented.
- The user has reported newer local edits not present on GitHub. Therefore this branch is not assumed to be the user's latest working tree.

## Google API research recorded on 2026-12-29

Official Google documentation currently describes Gemini Live as a stateful, low-latency streaming interface. The Google Cloud Gemini Live overview documents audio input as 16 kHz PCM, video/image input as JPEG at up to 1 frame per second, audio output as 24 kHz PCM, and a stateful WSS transport. It lists model-specific capabilities and limits.

Google's session-management documentation states that audio/video sessions have lifecycle and connection constraints, and describes session resumption and context-window compression. The exact endpoint, model ID, authentication method, SDK, region, quotas, and availability must be selected for the actual Google product/account used by Lifex-AI; do not mix Google AI Developer API and Vertex AI endpoint/authentication examples.

Official references:
- https://docs.cloud.google.com/gemini/platform/models/live-api
- https://docs.cloud.google.com/gemini/platform/models/live-api/start-manage-session
- https://docs.cloud.google.com/gemini/platform/models/live-api/best-practices
- https://ai.google.dev/gemini-api/docs/live

## What is prepared

1. A safe local-source packaging script is provided beside this file. It only reads the chosen project folder and writes a ZIP to the Windows Desktop. It skips generated build/cache folders and likely secret/key files. It does not edit source files.
2. The experiment remains isolated from existing Flutter, Android, Gradle, workflow, and application files.
3. The next technical phase is a read-only audit of the user's current local source, followed by an isolated prototype design.

## Explicitly not done

- No existing source file was edited, deleted, renamed, or reformatted.
- No `pubspec.yaml`, manifest, Gradle file, workflow, application ID, button, camera owner, or voice engine was changed.
- No Gemini Live runtime code or in-app connection is claimed.
- No tests or APK build were run.
- No merge to `main`, release, or replacement of an existing APK occurred.

## Integration gate

If the real integration requires changing any pre-existing file, stop and present:
- exact path;
- minimal proposed diff;
- why it is necessary;
- risk and rollback;
- whether the APK can remain side-by-side on the device.

Wait for the user's explicit approval before changing that file. A differently named APK file does not by itself prevent Android from updating an installed app with the same application ID.

## Next step

The user can run `PACKAGE_LOCAL_SOURCE_2026-12-29.ps1` from PowerShell, enter the local project root, and upload the resulting ZIP. Review the ZIP before upload if it contains private data. If the ZIP exceeds the chat upload limit, prepare a smaller source-only archive or split it into parts without modifying the working project.
