# Lifex-AI Web Integration Blueprint
**Status:** planning specification — not an implemented backend or API.
**Scope:** independent web portal under `Lifex-AI/lifex_web/`.
**Baseline reviewed:** Flutter source files on `main`.

## 1. Repository and implementation findings
A repository-tree review found no top-level backend, API, Supabase, Firebase, or infrastructure project. The web portal must therefore remain a static concept until an independently reviewed backend is selected and implemented.

Relevant Flutter source references reviewed:
- Health profile: `lib/screens/health_profile_screen.dart`
- AI hub: `lib/screens/ai_hub_screen.dart`
- Accessibility assistant: `lib/screens/accessibility_assistant_screen.dart`
- Appointments: `lib/screens/appointments_screen.dart`
- Blood requests: `lib/screens/blood_request_screen.dart`
- Women's health: `lib/screens/women_cycle_screen.dart`
- Remote/clinical monitoring: `lib/screens/clinical_watch_screen.dart`
- Wallet: `lib/screens/wallet_screen.dart`
- Admin: `lib/screens/admin_dashboard_screen.dart`

These references establish source-level alignment only. They do not establish that the web and Android app share a database, identity provider, API, or live state.

## 2. Non-negotiable architecture boundaries
1. Keep the web portal isolated from the Flutter app. Do not edit `main.dart`, `pubspec.yaml`, Android build files, or the medical knowledge library as part of web work.
2. The browser is an untrusted client. Enforce authentication, authorization, consent, validation, and audit policy on the server for every protected operation.
3. Do not expose provider secrets, payment secret keys, signing keys, database credentials, or privileged tokens in browser code.
4. Health information is private by default. A user must explicitly authorize each disclosure purpose and recipient; public search must never expose an individual's health record.
5. Collect and return only the minimum fields required for the requested operation.
6. Treat emergency access as a separately governed, narrowly scoped, time-limited and audited workflow. Do not implement blanket emergency access in the browser.
7. No diagnosis, treatment decision, blood availability, appointment availability, payment success, or device reading may be simulated or presented as real.
8. Keep a clear distinction between local-only Flutter features and services that require a server or licensed external provider.

## 3. Proposed logical architecture
- **Web client:** responsive presentation, accessible controls, client-side form validation, and session-aware navigation.
- **Identity and session service:** verified sign-in, short-lived access tokens, secure refresh/session rotation, account recovery and session revocation.
- **API gateway:** TLS-only entry point, request limits, schema validation, abuse protection and versioned routes.
- **Domain services:** health profile, appointments, blood coordination, women's health, remote monitoring, wallet/payment orchestration, AI gateway and administration.
- **Data layer:** encrypted storage, tenant/profile isolation, retention policies, backups and auditable migrations.
- **Audit and observability:** security events, consent changes, privileged access, payment events and operational health without logging raw medical content or secrets.
- **External integrations:** AI providers, healthcare organizations, laboratories, device vendors and licensed payment providers through isolated adapters.

A modular monolith may be the simplest initial server deployment, provided domain boundaries and authorization checks remain explicit. Microservices are not a prerequisite.

## 4. Draft API surface — proposed only
All routes below are design candidates. None currently exists or is callable.

| Domain | Candidate routes | Access rule |
|---|---|---|
| Session | `POST /v1/session`, `DELETE /v1/session`, `GET /v1/session` | Anonymous sign-in only where appropriate; authenticated session for reads/revocation |
| Health profile | `GET /v1/me/health-profile`, `PATCH /v1/me/health-profile` | Profile owner; field-level validation and audit |
| Consent and sharing | `GET /v1/me/consents`, `POST /v1/me/consents`, `DELETE /v1/me/consents/{id}` | Owner; purpose, recipient, scope and expiry required |
| Appointments | `GET /v1/me/appointments`, `POST /v1/appointment-requests` | Owner; real provider availability must be confirmed by provider integration |
| Blood network | `POST /v1/blood-requests`, `GET /v1/me/blood-requests` | Verified requester; anti-abuse and human/organization verification |
| Women's health | `GET /v1/me/womens-health`, `PATCH /v1/me/womens-health` | Owner and explicit consent; sensitive-data minimization |
| Remote monitoring | `GET /v1/me/observations`, `POST /v1/device-links` | Owner, approved device and explicit opt-in |
| Wallet | `GET /v1/me/wallet/transactions`, `POST /v1/payment-intents` | Authenticated owner; licensed payment provider handles card data |
| AI | `POST /v1/ai/sessions` | Authenticated, rate-limited; explicit disclosure consent before sending health data |
| Administration | `GET /v1/admin/overview`, `POST /v1/admin/actions` | Server-verified role and granular permission; immutable audit |

Use opaque identifiers, pagination, idempotency keys for retryable writes, consistent error envelopes, request correlation IDs and explicit API versioning. Never accept a client-supplied role as proof of authorization.

## 5. Data and consent rules
- Separate identity/account data from clinical/health data.
- Model consent with: subject, recipient, purpose, categories/fields, grant time, expiry, revocation time, and policy version.
- Check consent at read/write time on the server; revocation must affect subsequent requests promptly.
- Keep clinical audit records tamper-evident and limit their visibility.
- Do not put health data, access tokens, or session secrets in URL query strings, analytics events, browser logs, or local storage.
- Apply data minimization, retention/deletion workflows, export controls and backup lifecycle policies.
- Before any EU/EEA launch, obtain jurisdiction-specific privacy, medical-device, hosting, processor, and healthcare regulatory review. This document is not a compliance certification.

## 6. Domain-specific safeguards
### Health profile
Use field-level authorization and explicit recipient scopes. Do not copy broad or permissive client-side defaults into server policy without a privacy review.

### AI
Do not transmit a health profile by default. Require a clear user action and explain which data is sent to which provider. Keep provider credentials server-side and disclose that AI output is not a substitute for clinical judgment.

### Accessibility
Screen-reader support, keyboard navigation, visible focus, contrast and semantic labels are release requirements. Vision descriptions must be labelled unavailable unless a real inference service is connected and tested.

### Appointments and blood network
A request is not a confirmed booking or a verified blood match. Confirmation must originate from the relevant provider or authorized blood organization. Include abuse prevention and escalation procedures.

### Remote monitoring
Require explicit opt-in, device identity verification, freshness timestamps, units, provenance, and safe handling of stale/missing readings. Define alert ownership and escalation before enabling alerts.

### Wallet
Use hosted/tokenized payment flows from a licensed provider. Never handle raw card data or claim a transaction succeeded until the provider's verified server-side callback confirms it.

### Administration
Enforce role- and permission-based authorization server-side, require MFA for privileged accounts, use least privilege, and audit every sensitive administrative action. Hiding a button is not authorization.

## 7. Delivery sequence and acceptance gates
1. **Foundation:** select hosting and backend stack; document threat model, data classification, data flows, retention, recovery and ownership.
2. **Identity:** implement sign-in, session lifecycle, MFA policy, account recovery, role model and server-side authorization tests.
3. **Low-risk read-only integration:** connect non-sensitive public content first; add health-profile access only after consent and access-control tests pass.
4. **Domain APIs:** implement each service separately with schema, validation, audit, rate limits and integration tests.
5. **External providers:** add AI, booking, device and payment integrations only after credentials, contracts, callbacks and failure handling are tested.
6. **Clinical and privacy validation:** conduct security testing, accessibility audit, privacy review, and clinical workflow review where applicable.
7. **Release:** staging sign-off, backup/restore test, monitoring, incident response plan, rollback plan and production approval.

A domain is not production-ready until its authorization, consent, negative-path, audit, accessibility and recovery tests pass.

## 8. Immediate next engineering tasks
- Choose and document the backend/hosting stack and data residency requirements.
- Produce a data inventory and threat model before creating database tables.
- Define a machine-readable OpenAPI contract from the proposed routes after the identity and consent model is approved.
- Add a browser test harness for responsive layouts, navigation, keyboard access and screen-reader semantics.
- Keep all service calls disabled until the backend endpoints and their security controls exist.

## 9. Current truth statement
The current web portal is a static frontend concept with nine informational module routes. It is not connected to the Android application, a server, a database, a clinical system, a device, an AI service, a booking provider, or a payment gateway.
