# LIVEVERSE production architecture and release gates

This document separates the Flutter prototype from the services required for a real multi-user product. A feature is not production-ready merely because a UI control exists.

## 1. Client application

Current Flutter client includes:
- Discovery and recommended-room UI samples.
- Following, inbox and profile placeholder screens.
- Creator studio entry and an interactive live-room preview.
- Local demo interactions for comments, likes, gift selection, follow state, guest-seat toggle and quiet-mode toggle.
- Asset metadata for VIP 1–10, SUPPORT 1–100, gift identifiers and role labels.

All demo interactions are local to the running app and reset when the screen is closed or the app restarts.

## 2. Service boundaries

A production deployment needs separately secured services:

| Service | Responsibilities | Required controls |
| --- | --- | --- |
| Identity | Sign-up, sign-in, recovery, sessions | Rate limits, secure password handling, session revocation |
| Profiles | Profile, cover, avatar, follow graph | Privacy settings, ownership checks, upload validation |
| Live orchestration | Room creation, host state, guest seats | Host authorization, room lifecycle, capacity limits |
| Media | Real-time audio/video and adaptive quality | Short-lived tokens, encrypted transport, abuse reporting |
| Realtime messaging | Chat, pinned messages, polls | Server-side moderation, spam limits, block/mute enforcement |
| Trust and safety | Reports, moderation actions, appeals | Audit trail, escalation process, human review |
| Notifications | Follows, schedules and inbox events | Consent, preferences, delivery limits |
| Virtual economy | Demo-to-real ledger only after approval | Server-authoritative ledger, idempotency, reconciliation |
| Analytics | Reliability and product metrics | Data minimization, retention limits, access control |

## 3. Suggested API contract

These are proposed routes, not deployed endpoints:

- POST /v1/rooms — create a room after host authorization.
- POST /v1/rooms/{roomId}/join — request a short-lived viewer session.
- POST /v1/rooms/{roomId}/end — end a room; host-only.
- POST /v1/rooms/{roomId}/guest-requests — request a guest seat.
- PATCH /v1/rooms/{roomId}/guest-requests/{requestId} — host/moderator decision.
- POST /v1/rooms/{roomId}/messages — submit a chat message for server moderation.
- POST /v1/reports — report a user, room or message.
- POST /v1/blocks — create a block relationship.
- GET /v1/profiles/{userId} — read only fields allowed by profile privacy settings.

Every route must authenticate the caller, authorize the requested action on the server, validate input and apply rate limits. Never trust client-supplied role names, balances, VIP levels or SUPPORT points.

## 4. Role and progression rules

- Role labels in the Flutter catalog are display metadata, not permissions.
- The backend must store role grants and check them for every privileged operation.
- Owner, Super Admin, Admin and Moderator should have distinct, documented scopes.
- VIP subscription state must be verified server-side and must not be inferred from a client badge.
- SUPPORT level must be computed from a documented, auditable points policy.
- Gift sends must never directly grant a role or moderator capability.

## 5. Virtual gifts and economy

The current coin figures are demo labels only. Before any real purchase or withdrawal feature:
- Obtain legal and platform-policy review for each target region.
- Use a payment provider approved for the product and its age eligibility.
- Keep balances in a server-side append-only ledger with immutable transaction IDs.
- Make purchase and gift operations idempotent and reconcile provider events.
- Define refunds, chargebacks, fraud monitoring, account closure and dispute handling.
- Do not expose secrets, signing keys or provider credentials in the mobile app.
- Do not enable cash-out until identity, age, tax, sanctions and payout eligibility requirements have been reviewed and implemented.

## 6. Privacy and safety release gates

Before inviting public users:
- Complete a privacy/data-flow review and publish clear privacy terms.
- Add reporting, blocking, muting and moderator audit logs.
- Establish response workflows for abuse, impersonation and harmful content.
- Add age-appropriate defaults, guardian/legal review where required, and region-specific eligibility rules.
- Minimize collection of location, contacts and device identifiers.
- Set retention and deletion rules for messages, media and account data.
- Test account recovery, compromised sessions and moderator misuse.

## 7. Media and performance

The live-room preview does not use a camera, microphone or streaming provider. Production media requires:
- A selected real-time media provider and a server-issued short-lived room token.
- Host and guest publishing permissions enforced by the backend.
- Adaptive bitrate, reconnect strategy and audio-first fallback.
- Clear camera/microphone permission prompts and a visible broadcast state.
- Device, network, concurrency and regional latency testing.

## 8. Release checklist

- [ ] Configure and deploy backend environments (development, staging, production).
- [ ] Configure database, migrations, backups and access policies.
- [ ] Select and integrate identity provider.
- [ ] Select and integrate real-time media provider.
- [ ] Implement chat and moderation service.
- [ ] Implement reporting, blocking, appeals and moderator tooling.
- [ ] Implement push notifications and privacy preferences.
- [ ] Complete original/licensed visual assets and animation optimization.
- [ ] Complete security, privacy, accessibility and load testing.
- [ ] Configure Android signing and store listing compliance.
- [ ] Complete regional legal review before any real-money feature.

## 9. Current status

The repository contains a Flutter UI prototype, asset metadata, a local live-room interaction preview, catalog unit tests and a GitHub Actions workflow definition. No backend, media provider, identity provider, production database, payment provider or payout service has been connected. CI results must be checked in GitHub Actions; the presence of a workflow file alone does not prove that a run passed.
