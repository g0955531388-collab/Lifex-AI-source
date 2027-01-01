# Lifex-AI Parallel Web Portal

An independent, responsive web concept for **Lifex-AI Global Health Network**.

## Current structure
- `index.html` — Arabic RTL-first landing page, responsive navigation, searchable module directory, and introductory assistant modal.
- `module.html` — shared detail-page template that renders nine distinct module pages using the `module` query parameter.
- Module routes currently include: `health-record`, `ai-center`, `visual-access`, `doctors-appointments`, `blood-network`, `womens-health`, `remote-monitoring`, `wallet`, and `admin`.

## Engineering documents\n- [Integration blueprint](INTEGRATION_BLUEPRINT.md) — proposed architecture, security and consent rules, API candidates and delivery gates.\n- [QA and release checklist](TEST_PLAN.md) — responsive, accessibility, privacy, security and domain acceptance tests.\n\n## Preview
Open `index.html` in a browser. Select any module card to open its dedicated detail route, for example:
`module.html?module=health-record`.

No build step or dependency installation is required. The existing project seal is referenced from the repository's `main` branch by URL.

## Flutter alignment\nThe detail template includes a per-module note referencing relevant Flutter screen or feature files observed on `main`. These notes are source-level alignment references, not proof that the web portal shares runtime state or backend services with the Android app. Notable distinctions preserved from the Flutter source comments include local-only appointments, local blood-request notifications pending server integration, and explicit opt-in/visible-notification behavior for clinical monitoring.\n\n## Implementation boundary
This is a **static frontend concept**, not a connected health platform. It does not authenticate users, access health records, provide clinical advice, process payments, book appointments, connect medical devices, or call AI/backend services. The module pages describe intended roles and development requirements; they do not imply that these capabilities are implemented.

## Original app protection
All web work is isolated under `Lifex-AI/lifex_web/`. No original Flutter, Dart, Android, application configuration, or medical knowledge library files are changed. This branch is separate from `main` and has not been merged or deployed.
