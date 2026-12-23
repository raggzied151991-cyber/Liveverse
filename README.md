# LIVEVERSE

LIVEVERSE is a Flutter-first prototype for a global live-streaming community.

## Current milestone
This repository starts with a runnable mobile UI foundation:
- Home/live discovery screen
- Live room preview layout
- Bottom navigation
- Profile screen with a cover, prominent avatar, and continuous layout
- Calm visual palette (no neon-heavy styling)

## Run locally
1. Install Flutter SDK.
2. Run `flutter pub get`.
3. Run `flutter run`.

## Important prototype boundaries
This first milestone is a front-end prototype. Real video streaming, authentication, chat delivery, moderation services, notifications, payments, gifts, and withdrawals require secure backend services and provider integrations. No real-money transactions are implemented.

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
