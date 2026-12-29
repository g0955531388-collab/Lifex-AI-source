# MASTER — Gemini Live Camera Experiment

> Created: 2026-12-29
> Repository: `g0955531388-collab/Lifex-AI-source`
> Working branch: `checkpoint/gemini-live-accessibility-handoff-2026-12-29`
> Status: Isolated experiment documentation; no application source files modified.

## 1. Purpose

This dated folder is the dedicated workspace for evaluating and developing a genuine Gemini Live camera-and-voice experience for Lifex-AI. It separates the experiment from the existing application source so that the current working app remains protected.

## 2. Why it was created

The existing Lifex-AI visual-assistance flow must not be disturbed while the Gemini Live capability is investigated. The experiment will determine whether a continuous or near-real-time camera stream can be connected to Gemini Live, how audio input and spoken responses should work, and how the feature can later be integrated safely.

## 3. Non-negotiable source protection rules

1. Do not edit, delete, rename, reformat, or replace any file that existed before this experiment.
2. Do not modify `main`, merge this branch, or replace any existing APK.
3. Put all experiment code, tests, notes, and configuration in this dated folder or in other clearly dated new files only.
4. Do not change `pubspec.yaml`, Android manifests, Gradle files, existing Dart files, or existing workflows without the user's explicit approval.
5. Preserve the current local source as the user's authoritative working copy. The GitHub repository may not contain the user's latest local changes.
6. Never embed a permanent Gemini API key in the Flutter application. Select an authentication design only after checking current official Google documentation; prefer a secured backend or supported short-lived credentials.
7. Do not claim that the existing in-app camera button is connected until an approved integration point has been implemented and verified on a device.

## 4. Experiment scope

- Verify the current official Gemini Live API capabilities, supported models, connection protocol, media formats, authentication, quotas, and lifecycle requirements.
- Map the current Lifex-AI camera ownership, permissions, frame acquisition, audio input/output, speech engine, and screen lifecycle before designing integration.
- Prototype camera frame transport and live session handling in isolation.
- Define audio capture/playback, interruption, cancellation, reconnect, timeout, backpressure, and resource-release behavior.
- Preserve the existing local visual assistant as a fallback. Cloud failure or permission denial must not disable local assistance.
- Design clear user-visible states: idle, requesting permission, connecting, live, reconnecting, interrupted, failed, and stopped.
- Test privacy indicators and explicit camera/microphone permission handling.

## 5. Acceptance criteria

The experiment is successful only when all applicable checks pass:

1. The camera stream reaches a real Gemini Live session, not a sequence falsely described as continuous streaming.
2. The model's visual responses correspond to current frames and do not rely on stale frames as if they were live.
3. Spoken interaction works with controlled latency and no overlapping or runaway audio.
4. Pause, stop, screen disposal, permission denial, network loss, and reconnect release or restore resources safely.
5. Backpressure and frame throttling prevent unbounded queues and excessive transmission.
6. The local assistant remains usable when cloud access is unavailable.
7. Tests and device verification are recorded with exact device, build, date, and outcome.
8. Any required change to a pre-existing file is listed separately and awaits explicit user approval.

## 6. Work stages

### Stage A — Repository and architecture audit
Read relevant files and branches without modifying them. Identify the camera owner, existing visual pipeline, audio architecture, app lifecycle, and the actual button entry point.

### Stage B — Official API verification
Use current official Google documentation to confirm the Live API contract before choosing model IDs, endpoints, transport, or authentication.

### Stage C — Isolated prototype
Implement new experiment files only. Keep them independent of the existing app until a safe integration mechanism is proven.

### Stage D — Verification
Add isolated tests for session lifecycle, frame throttling, backpressure, permission denial, reconnect, cancellation, and spoken-state handling. Run only checks that the available environment can genuinely execute and record the results.

### Stage E — Integration decision
If integration requires touching an existing file or project configuration, stop and present the exact file, minimal diff, reason, and risks for approval. Do not proceed on assumed consent.

### Stage F — Build and handoff
Only after an approved integration and successful verification, build a separate APK artifact. Do not overwrite the user's existing APK. Provide a download link only after confirming the artifact exists and recording its size and SHA-256.

## 7. Current baseline and boundaries

- Baseline branch: `main`.
- Last verified `main` commit at the time this folder was created: `6b50c64ad0123144a65947bddd66cdd82090cdbd` (2026-10-08).
- Experiment checkpoint branch: `checkpoint/gemini-live-accessibility-handoff-2026-12-29`.
- Checkpoint commit before this folder: `8fdede56d8d41a12948f8ac9d2aa536e391c79bc`.
- The user has reported newer changes in the local working copy that have not been pushed to GitHub. Therefore, GitHub `main` must not be treated as a complete copy of the user's current local project.
- This folder is documentation and experiment workspace only. Its creation does not connect Gemini Live to the existing app or activate the current camera button.

## 8. Required work log

For every new file or meaningful experiment step, record:

- Date and time (with timezone)
- New file path
- Purpose
- Whether any pre-existing file was touched (expected: no)
- Commands actually run
- Test/build results
- SHA-256 for deliverable files where applicable
- Open issues and next safe step

## 9. Ownership and decision rule

The user retains control of the existing Lifex-AI source and all integration decisions. The assistant may prepare isolated new work, inspect repository content, and report evidence. Any action that changes pre-existing project files, the main branch, or the currently used APK requires explicit approval first.

---

**Master status:** Folder definition recorded on 2026-12-29. No Gemini Live runtime implementation or in-app integration is claimed by this document.