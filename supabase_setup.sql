-- ============================================================
--  Clarity — database setup
--  Run this ONCE in Supabase → SQL Editor → New query → Run.
--  It creates the positions table and locks every row to its
--  owner, so no user can ever read or change another user's data.
-- ============================================================

create table if not exists public.positions (
  id         uuid primary key default gen_random_uuid(),
  user_id    uuid not null default auth.uid() references auth.users (id) on delete cascade,
  ticker     text not null,
  amount     numeric not null check (amount >= 0),   -- money you put in
  buy_price  numeric not null check (buy_price >= 0), -- your average buy price
  created_at timestamptz not null default now()
);

-- Turn on Row-Level Security (this is the guardrail).
alter table public.positions enable row level security;

-- A user may only SEE their own rows.
create policy "read own positions"
  on public.positions for select
  using (auth.uid() = user_id);

-- A user may only ADD rows owned by themselves.
create policy "insert own positions"
  on public.positions for insert
  with check (auth.uid() = user_id);

-- A user may only CHANGE their own rows.
create policy "update own positions"
  on public.positions for update
  using (auth.uid() = user_id);

-- A user may only DELETE their own rows.
create policy "delete own positions"
  on public.positions for delete
  using (auth.uid() = user_id);
