# LIVEVERSE

LIVEVERSE is a Flutter-first prototype for a global live-streaming community.

## Current milestone
This repository starts with a runnable mobile UI foundation:
- Home/live discovery screen
- Interactive live-room UI preview (local demo only; no camera/microphone broadcast)
- Bottom navigation and creator studio preview
- Demo comments, likes, gift interactions, follow toggle, guest-seat toggle, and quiet-mode controls
- Central asset metadata for VIP 1–10, SUPPORT 1–100, gifts, and role labels
- Profile screen with a cover, prominent avatar, and continuous layout
- Calm visual palette (no neon-heavy styling)

## Run locally
1. Install Flutter SDK.
2. Run `flutter pub get`.
3. Run `flutter run`.

## Quality checks
GitHub Actions runs `flutter analyze` and `flutter test` on pushes and pull requests to `main`.

## Important prototype boundaries
This repository remains a front-end prototype. Real video streaming, authentication, chat delivery, moderation services, notifications, payments, gifts, and withdrawals require secure backend services and provider integrations. No real-money transactions are implemented.

## Product principles
- Privacy and user safety by default.
- Clear reporting and moderation pathways before public launch.
- No display of sensitive personal information.
- Monetization must be transparent and age-appropriate.

## Visual asset catalogue
- `assets/ASSET_MANIFEST.json` defines VIP frames (10), SUPPORT badges (100), role insignia, nameplates, and animated gift families.
- `docs/VISUAL_ASSET_SYSTEM.md` records the approved visual direction and motion requirements.
- `docs/ASSET_ACQUISITION_AND_LICENSES.md` defines the rights checks required before adding any third-party artwork.

The catalogue is a plan and metadata structure; final licensed artwork and animation files still need to be supplied or commissioned and then integrated into the Flutter UI.

## Production architecture and release gates
See [docs/PRODUCTION_ARCHITECTURE_AND_RELEASE_GATES.md](docs/PRODUCTION_ARCHITECTURE_AND_RELEASE_GATES.md) for service boundaries, proposed API contracts, security requirements and the release checklist.

## Backend API blueprint
See [docs/API_CONTRACT_BLUEPRINT.md](docs/API_CONTRACT_BLUEPRINT.md) for the proposed secure service endpoints and server-side safeguards.

## Seven-stage delivery plan
See [docs/SEVEN_STAGE_DELIVERY_PLAN.md](docs/SEVEN_STAGE_DELIVERY_PLAN.md) for the remaining milestones and the evidence required to mark each stage complete.

## Not yet production-ready
The live-room screen is an interaction preview only. It does not capture camera or microphone input, publish a stream, deliver messages to other users, or persist likes and gifts. The following work is still required before a public release:
- Secure sign-in, account recovery, profiles, database and access-control rules.
- Real-time video infrastructure, chat transport, guest-seat media routing and network adaptation.
- Server-enforced moderation, reporting, blocking, age-appropriate safety and abuse response.
- Push notifications and live scheduling.
- A server-side virtual wallet ledger, payment-provider integration, refunds, fraud controls and legally reviewed payout eligibility.
- Original or properly licensed VIP frames, SUPPORT badges, role artwork and optimized gift animations.
- Device testing, privacy/security review, load testing and release signing.

Demo gift coin numbers are UI sample values only. They are not purchase prices, balances, or withdrawable funds.
