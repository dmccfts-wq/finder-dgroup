-- ============================================================================
-- Name Manager — setup SQL
-- Run this once in your Supabase project's SQL Editor before using the app.
-- ============================================================================

create extension if not exists "pgcrypto";

create table if not exists names (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  note text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table names enable row level security;

-- This app has no login screen — anyone with your Supabase URL + anon key
-- can read and write this table. That's fine for a personal/private tool
-- you don't share widely, but do NOT publish these keys somewhere public.
-- If you need real access control later, say so and I'll add Supabase Auth.
drop policy if exists "public full access" on names;
create policy "public full access" on names
  for all
  using (true)
  with check (true);
