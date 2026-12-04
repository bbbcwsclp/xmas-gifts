-- Run once in the Supabase dashboard: SQL Editor > New query > paste > Run.
-- Creates two tables for the marketing pages:
--   waitlist  - emails from the landing page
--   feedback  - answers from the friends-and-family feedback form
-- Visitors can only ADD rows. They cannot read, change or delete anyone's
-- entries. You read them in the Supabase Table Editor (or export to CSV).

create table if not exists public.waitlist (
  id         bigint generated always as identity primary key,
  email      text not null unique check (email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$' and length(email) <= 254),
  source     text check (length(source) <= 40),
  created_at timestamptz not null default now()
);

create table if not exists public.feedback (
  id           bigint generated always as identity primary key,
  name         text check (length(name) <= 60),
  usage        text check (length(usage) <= 40),
  loved        text check (length(loved) <= 1000),
  annoying     text check (length(annoying) <= 1000),
  would_pay    text check (would_pay in ('yes','maybe','no')),
  definite_yes text check (length(definite_yes) <= 1000),
  can_quote    boolean not null default false,
  created_at   timestamptz not null default now()
);

alter table public.waitlist enable row level security;
alter table public.feedback enable row level security;

-- Insert-only for anonymous visitors. No select/update/delete policies,
-- so nobody using the public key can read the lists back.
drop policy if exists "anyone can join the waitlist" on public.waitlist;
create policy "anyone can join the waitlist" on public.waitlist
  for insert to anon with check (true);

drop policy if exists "anyone can send feedback" on public.feedback;
create policy "anyone can send feedback" on public.feedback
  for insert to anon with check (true);
