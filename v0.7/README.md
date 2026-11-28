# AMORA 0.7 — Real Connection, Refined

Mobile-first refinement of the AMORA dating prototype.

## 0.7 updates
- Refined typography, spacing, premium ivory/burgundy/rose visual system and mobile layout
- Redesigned discovery profile cards using typographic monograms instead of emoji placeholders
- Expanded discovery filters: age range, relationship intent, city and sorting
- Profile editor: city, bio, relationship intent and selectable interests
- Local profile photo upload with client-side resizing
- Daily mood, stories shortcuts, daily question, moments feed
- Sent-interest list and connection area
- Demo-only hide profile interaction

## Run
GitHub Pages: https://tainguyen1234.github.io/AMORA/v0.7/

## Limitations and privacy
This is a frontend prototype. The member cards are fictional sample profiles, not real users. Registration/session data is read from the earlier AMORA 0.3 local browser storage. Posts, likes, sent-interest actions and profile photo are stored only on the current device/browser. No server-side authentication, database, cloud photo storage, incoming requests, mutual matching, realtime messaging, identity verification, or production moderation is implemented. Never use real passwords or sensitive personal information in this demo.

## Production path
Use a dedicated AMORA Supabase project (not an unrelated project), secure Auth, RLS-protected profile and interaction tables, private photo storage, consent-based matching, realtime chat, reporting/blocking and moderation.
