# AMORA 0.9.1 — Refined Connection

Built from the working 0.9 Supabase-backed app; 0.9 remains unchanged.

## UX improvements
- Refined discovery header and visual hierarchy
- Search member display name and bio
- Filter by city and relationship goal
- Reset filters and show result count / helpful empty state
- Show age when birth date is available
- Show shared interests as a transparent heuristic, not AI compatibility
- Improved focus, spacing, cards and mobile safe-area styling

## Backend
Uses the existing AMORA Supabase project and existing tables/policies. No schema changes in this version.

## Limitations
- Member avatars are not yet displayed in discovery. The avatar bucket is private and current storage policies only permit each user to read their own file. Secure signed-URL delivery is needed before showing other members' photos.
- Verification is server-controlled; clients cannot self-verify.
- Shared-interest count is not psychological or AI matching.
- Moderation workflow, push notifications, age-verification workflow, account deletion, and production privacy/legal review remain required.
