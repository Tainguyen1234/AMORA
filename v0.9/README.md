# AMORA 0.9 — Real Members

This version connects to the dedicated AMORA Supabase project.

## Backend
- Project ref: uzqmfeejniljcbxqdgra
- Region: ap-southeast-1 (Singapore)
- Tables: profiles, likes, matches, messages, moments, blocks, reports
- Auth: Supabase email/password
- Storage: private amora-avatars bucket
- Realtime: messages table publication enabled
- RLS enabled on all application tables; owner/participant policies applied
- Mutual likes create a match via database trigger

## Preview
https://tainguyen1234.github.io/AMORA/v0.9/

## Setup notes
The browser app uses the Supabase publishable key only. No service-role key is included.
Email confirmation may be required depending on Auth settings. Configure the production email provider, allowed redirect URLs, and SMTP before public launch.

## Current limitations
- No verified identity workflow yet; is_verified defaults false and must never be self-assigned by clients.
- Profile photo bucket is private; signed URLs are used for the current user's own avatar. A server-side signed-photo delivery flow is needed before displaying other members' private photos.
- Mutual-match creation is implemented, but the chat list currently labels conversations generically rather than resolving counterpart profiles.
- Reports are stored for review but there is no moderation console or response SLA yet.
- Age gate currently checks birth_date if supplied; production onboarding must require a valid date of birth and verify age before profile discovery.
- No push notifications, payments, AI matching, or full account deletion workflow yet.
- Before launch, complete RLS testing, abuse/rate limiting, email deliverability, privacy policy, terms, and security review.

Never put service_role keys in this repository.
