# Lifex-AI Web Portal — QA and Release Checklist
**Status:** test plan; no browser execution is claimed by this document.

## A. Current static portal checks
- [ ] Open `index.html` directly and confirm no build step is required.
- [ ] Confirm Arabic is the default language and the document direction is RTL.
- [ ] Confirm all nine module cards open the correct `module.html?module=...` route.
- [ ] Confirm unknown or missing module keys fall back to the health-profile detail page.
- [ ] Confirm the home/back links return to the module directory.
- [ ] Confirm the module name, intro, role, feature list and Flutter alignment note match the selected module.
- [ ] Confirm the mobile navigation opens and closes and does not cover content permanently.
- [ ] Confirm module search filters the intended cards and an empty result is understandable.
- [ ] Confirm the language control communicates its current partial-translation behavior; do not imply that the whole site is translated if only selected strings change.
- [ ] Confirm the assistant modal can be opened and dismissed with keyboard and touch.
- [ ] Confirm no control implies that login, clinical records, appointments, AI, payments or device data are live.

## B. Responsive and accessibility checks
Test at 320px, 360px, 390px, 768px, 1024px and 1440px viewport widths.
- [ ] No horizontal overflow or clipped text.
- [ ] Navigation and cards remain usable at narrow widths.
- [ ] All interactive controls have accessible names and visible focus.
- [ ] Full keyboard operation: Tab, Shift+Tab, Enter, Space and Escape where applicable.
- [ ] Correct heading hierarchy, landmarks, link purposes and form labels.
- [ ] Text contrast meets WCAG 2.2 AA; verify rather than infer from appearance.
- [ ] Screen-reader review with TalkBack and NVDA/VoiceOver.
- [ ] Reduced-motion preference is respected if animation is introduced.
- [ ] Browser zoom at 200% and 400% remains usable.

## C. Security and privacy checks before any API integration
- [ ] No secrets or privileged credentials in HTML, JavaScript, source maps or repository history.
- [ ] TLS-only deployment, secure session cookies, CSRF protections where cookie auth is used, and a documented CSP.
- [ ] Server-side authorization on every protected endpoint; client-side visibility is never treated as access control.
- [ ] Consent is purpose-specific, recipient-specific, revocable and checked server-side.
- [ ] No health data or tokens in URLs, analytics, console logs or error telemetry.
- [ ] Rate limits, abuse protection, input validation and safe error responses.
- [ ] Audit events for sensitive reads, writes, consent changes, administrative actions and payment state transitions.
- [ ] Retention, export, correction and deletion workflows are documented and tested.
- [ ] Backups and restore procedures are tested; incident response ownership is assigned.

## D. Domain acceptance tests
- **Health profile:** cross-account access denied; field-level consent enforced; revocation blocks later reads.
- **AI:** no health data transmitted without explicit action and disclosure; provider secrets remain server-side.
- **Accessibility:** unavailable inference is reported honestly; keyboard and screen-reader operation verified.
- **Appointments:** request is not labelled confirmed until provider confirmation is received and validated.
- **Blood network:** requests are verified, abuse controls tested, and no match/availability is fabricated.
- **Women's health:** highly sensitive fields are isolated and only accessible to the profile owner or explicitly authorized recipient.
- **Remote monitoring:** readings include source, unit and timestamp; stale/missing readings cannot appear current; opt-out stops collection.
- **Wallet:** payment success comes only from verified provider-side confirmation; raw card data never enters Lifex-AI systems.
- **Admin:** MFA and granular server-side permissions enforced; unauthorized actions denied and audited.

## E. Release gates
A release requires:
1. All critical functional and accessibility checks passed.
2. Security and privacy review signed off.
3. Domain-specific integration tests passed in staging.
4. Backup/restore and rollback verified.
5. Monitoring, support ownership and incident response documented.
6. Product owner approval of the exact deployed commit.

## Current execution status
No browser, device, penetration, accessibility or integration test is claimed as executed. This checklist is the acceptance plan for the next implementation stage.
