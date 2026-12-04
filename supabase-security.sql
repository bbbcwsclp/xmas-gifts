-- Run this in the Supabase dashboard: SQL Editor > New query > paste > Run.
--
-- The page uses the public (anon) key, which anyone who opens the page can read.
-- Row-level security (RLS) decides what that key is allowed to do.
--
-- STEP 1: see what is allowed today. If a policy for "anon" or "public" allows
-- insert, update or delete, anyone with the page link can change or wipe the list.
select tablename, policyname, roles, cmd, qual, with_check
from pg_policies where schemaname = 'public' and tablename in ('people','gifts');

-- STEP 2: turn RLS on (safe to run more than once).
alter table public.people enable row level security;
alter table public.gifts  enable row level security;

-- STEP 3: pick ONE option.

-- Option A, read-only page: anyone with the link can view, nobody can edit from
-- the page. You edit in the Supabase table editor instead.
-- First drop any existing write policies listed in step 1, e.g.:
--   drop policy "<policyname>" on public.gifts;
create policy "anyone can read people" on public.people for select to anon using (true);
create policy "anyone can read gifts"  on public.gifts  for select to anon using (true);

-- Option B, editable page: keep anon write policies, but only share the link
-- with people you trust, and never post it publicly. Anyone who gets the
-- link can edit or delete everything. Real protection needs sign-in (Supabase Auth),
-- which this page doesn't have yet.
