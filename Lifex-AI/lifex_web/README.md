# Lifex-AI Global Health Network — Web Portal

**Project date:** 1 January 2027  
**Project identity:** Lifex-AI Global Health Network  
**Tagline:** التكنولوجيا من أجل الدمج الإنساني والصحة والكرامة الإنسانية.

## Full attribution

- **Invention, co-founding and project authorship:** غازي سليم بكفلاوي — خبير الهندسة الطبية.
- **Co-ownership and project management:** رباب محمود الحايك.
- **Project:** Lifex-AI Global Health Network.
- **Date of this web-portal edition:** 2027-01-01.

This attribution identifies the project roles supplied by the project owners. It does not by itself constitute a legal registration, patent grant, trademark registration, or transfer of intellectual-property rights.

## Current structure

- `index.html` — Arabic RTL-first landing page, responsive navigation, searchable module directory, and introductory assistant modal.
- `module.html` — shared detail-page template rendering nine distinct module pages using the `module` query parameter.
- Module routes: `health-record`, `ai-center`, `visual-access`, `doctors-appointments`, `blood-network`, `womens-health`, `remote-monitoring`, `wallet`, and `admin`.

## Engineering documents

- [Integration blueprint](INTEGRATION_BLUEPRINT.md) — proposed architecture, security and consent rules, API candidates and delivery gates.
- [QA and release checklist](TEST_PLAN.md) — responsive, accessibility, privacy, security and domain acceptance tests.
- [Project identity and attribution](PROJECT_IDENTITY.md) — project scope, attribution and implementation boundaries.

## Preview

Open `index.html` in a browser. Select any module card to open its detail route, for example:

`module.html?module=health-record`

No build step or dependency installation is required. The existing project seal is referenced from the repository's `main` branch by URL.

## Flutter alignment

The detail template includes per-module notes referencing relevant Flutter screen or feature files observed on `main`. These are source-level alignment references, not proof that the web portal shares runtime state or backend services with the Android app. Notable distinctions preserved from the Flutter source include local-only appointments, local blood-request notifications pending server integration, and explicit opt-in/visible-notification behavior for clinical monitoring.

## Implementation boundary

This is a **static frontend concept**, not a connected health platform. It does not authenticate users, access health records, provide clinical advice, process payments, book appointments, connect medical devices, or call AI/backend services. The module pages describe intended roles and development requirements; they do not imply that these capabilities are implemented.

## Original app protection

All web work is isolated under `Lifex-AI/lifex_web/`. No original Flutter, Dart, Android, application configuration, or medical knowledge library files are changed. This work remains on the independent branch `web/parallel-portal-2027-01-01`; it has not been merged into `main` or deployed.
