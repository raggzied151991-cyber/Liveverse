# LIVEVERSE — Seven-Stage Delivery Plan

This plan tracks the remaining work from the current Flutter prototype toward a carefully reviewed release. A stage is not complete merely because its design is documented; implementation and verification evidence are required.

## Stage 1 — Stabilize the Flutter foundation
- Keep the app building on the supported Flutter toolchain.
- Resolve analyzer errors and run widget/catalog tests in GitHub Actions.
- Add regression tests for navigation and demo live-room controls.
- Record the exact CI result before moving the baseline forward.

**Exit evidence:** latest GitHub Actions run succeeds for dependency install, analysis, and tests.

## Stage 2 — Finish the core app experience
- Refine Discover, Following, Create, Inbox, and Profile flows.
- Add usable empty, loading, and error states.
- Keep the profile cover and avatar prominent; avoid a square-tile profile layout.
- Make navigation and accessibility labels consistent.

**Exit evidence:** tested navigation and screen-level widget coverage.

## Stage 3 — Complete the LIVEVERSE identity system
- Implement VIP 1–10, SUPPORT 1–100, role badges, and profile/live nameplates.
- Replace placeholders only with original or properly licensed artwork.
- Respect reduced-motion settings and avoid excessive animation on low-end devices.

**Exit evidence:** catalog validation, asset license records, and visual/performance checks.

## Stage 4 — Build secure account and app services
- Design authentication, profiles, follows, posts, inbox, and notification APIs.
- Add server-side authorization, secure session handling, rate limits, and data validation.
- Never ship secret keys in the mobile app.

**Exit evidence:** reviewed API contracts, security tests, and a controlled staging environment.

## Stage 5 — Add real-time live infrastructure
- Select a reputable streaming provider after evaluating cost, regional availability, latency, moderation hooks, and privacy.
- Implement host publishing, viewer playback, reconnect behavior, adaptive quality, guest seats, and 1v1/2v2 PK as server-authorized features.
- Keep the local preview clearly marked as demo until a real stream is connected.

**Exit evidence:** staging tests on real devices and variable network conditions.

## Stage 6 — Safety, moderation, privacy, and governance
- Implement reporting, blocking, moderator actions, abuse escalation, and auditable enforcement.
- Add age-appropriate defaults, privacy controls, data deletion/export processes, and clear community rules.
- Require qualified adult/legal review before any public launch or monetization.
- Do not enable real-money purchases, transfers, or payouts in this prototype.

**Exit evidence:** documented safety review, tested moderation flows, and privacy/legal sign-off.

## Stage 7 — Device QA and release preparation
- Test supported Android devices, screen sizes, accessibility, battery, memory, and network behavior.
- Configure signing and release pipelines securely outside source control.
- Prepare store listing, support contact, privacy policy, incident response, and staged rollout/rollback.
- Publish only after all earlier exit criteria are met.

**Exit evidence:** signed release candidate, completed QA checklist, and release approval.

## Current status
- Stage 1 is in progress. The latest widget-test update has triggered GitHub Actions; its result must be checked before Stage 1 can be marked complete.
- The current repository is a Flutter UI prototype. It is not yet a production livestream service.
