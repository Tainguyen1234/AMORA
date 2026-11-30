-- AMORA 1.1: policies for incoming interests and private chat
-- Run this in Supabase Dashboard > SQL Editor > New query.
-- This migration does not delete user data.

alter table public.likes enable row level security;
alter table public.matches enable row level security;
alter table public.messages enable row level security;

drop policy if exists amora_likes_read_sender_or_recipient on public.likes;
create policy amora_likes_read_sender_or_recipient
on public.likes for select to authenticated
using (auth.uid() = sender_id or auth.uid() = recipient_id);

drop policy if exists amora_likes_insert_own_sender on public.likes;
create policy amora_likes_insert_own_sender
on public.likes for insert to authenticated
with check (auth.uid() = sender_id and sender_id <> recipient_id);

drop policy if exists amora_matches_read_participants on public.matches;
create policy amora_matches_read_participants
on public.matches for select to authenticated
using (auth.uid() = user_a or auth.uid() = user_b);

drop policy if exists amora_messages_read_match_participants on public.messages;
create policy amora_messages_read_match_participants
on public.messages for select to authenticated
using (
  exists (
    select 1 from public.matches m
    where m.id = match_id
      and (m.user_a = auth.uid() or m.user_b = auth.uid())
  )
);

drop policy if exists amora_messages_insert_match_participants on public.messages;
create policy amora_messages_insert_match_participants
on public.messages for insert to authenticated
with check (
  sender_id = auth.uid()
  and exists (
    select 1 from public.matches m
    where m.id = match_id
      and (m.user_a = auth.uid() or m.user_b = auth.uid())
  )
);
