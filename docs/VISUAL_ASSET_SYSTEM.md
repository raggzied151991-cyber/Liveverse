# LIVEVERSE Visual Identity and Asset System

This document records the visual asset direction approved for LIVEVERSE, based on the user's supplied visual references. The references guide quality, hierarchy, and visual language; LIVEVERSE assets must be original and must not copy another app's exact artwork, logos, names, or layouts.

## 1. VIP profile frames (VIP 1–10)
- Create ten distinct circular or softly shaped avatar frames, one for each VIP tier.
- Each tier has a recognizable silhouette, ornament, color family, and small tier marker.
- Progression should feel increasingly prestigious without making lower tiers unreadable.
- Use the frames around profile photos and beside names in live rooms, comments, and user lists.
- Keep the center transparent/clear so the user's photo remains visible.
- Provide static PNG/WebP assets first; add lightweight animated variants where useful.

## 2. SUPPORT badges (levels 1–100)
- Build a scalable badge progression across levels 1–100, grouped into ten progression bands.
- Each band has its own visual identity and color family; show the exact numeric level clearly.
- Higher levels may use richer details and more elaborate entry effects, while lower levels remain attractive and legible.
- Level 100 title: Ultimate Legend.
- Show badges beside the username in live rooms and on profiles; do not confuse SUPPORT with VIP.

## 3. Nameplates and title bars
- Design horizontal nameplates for VIP, SUPPORT, creator, moderator, agency, and special achievements.
- Keep text contrast high and reserve enough room for long usernames/localized labels.
- Include compact and full-width variants for live overlays and profile pages.
- Motion should be subtle and short; provide a static fallback.

## 4. Roles and organization frames
- Original visual families for OWNER, ADMIN, SUPER ADMIN, MODERATOR, AGENCY, and other approved roles.
- Role access is assigned by the platform, not purchased as a cosmetic item.
- Role frames must remain visually distinct from VIP and SUPPORT badges.
- Avoid implying a role or authority that the account does not actually have.

## 5. Gift catalogue and animated gift direction
- Create original 3D-style gift artwork across accessible, celebration, premium, seasonal, and signature categories.
- Gift concepts may include flowers, keepsakes, animals, vehicles, fantasy creatures, travel, music, and celebration effects.
- Target animation duration: approximately 6–7 seconds for featured gifts; shorter effects may be used for simple gifts.
- Each animation should have a clear beginning, reveal/action, hero moment, and gentle finish.
- Keep the main subject centered and readable on phones; avoid covering the host's face, comments, or controls.
- Include reduced-motion/static alternatives and sound-off support.
- Use transparent backgrounds where practical and optimize file sizes for mobile data and performance.

## 6. Visual style
- Premium, polished, detailed 3D finish with readable silhouettes and restrained glow.
- Preferred palette: warm gold, ruby red, pearl white, soft teal, and occasional lavender/blue.
- Avoid harsh neon, excessive bloom, clutter, and tiny unreadable ornament.
- Maintain a consistent LIVEVERSE identity across frames, badges, nameplates, and gifts.

## 7. Asset and implementation standards
- Keep each asset as an independent file with a stable identifier, tier/category, and version.
- Suggested asset families: `vip/frame_01..10`, `support/badge_01..100`, `roles/*`, `nameplates/*`, and `gifts/*`.
- Store animation metadata separately: duration, loop behavior, sound availability, reduced-motion fallback, and display limits.
- Use compressed formats appropriate to the target platform; test on mid-range Android devices and weak networks.
- Add assets progressively; do not ship a huge unoptimized bundle in the initial app download.
- Ensure all labels are localizable and that the icon remains legible at small sizes.

## 8. Product integrity
- These are approved design requirements and planned asset families, not a claim that all artwork or animations have already been produced or integrated.
- Any coin price, purchase, payout, or real-money feature must be separately reviewed and implemented with appropriate legal, age, payment, fraud, and safety controls.
- Demo assets and prototype balances must never imply a real purchase or cash-out is available.
