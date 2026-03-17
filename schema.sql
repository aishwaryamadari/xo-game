-- ============================================================
-- XO GAME — SUPABASE SQL SCHEMA
-- Run this entire file in Supabase → SQL Editor → New Query
-- ============================================================

-- 1. PROFILES TABLE (stores user stats)
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  username text not null,
  wins integer default 0,
  losses integer default 0,
  draws integer default 0,
  created_at timestamptz default now()
);

-- 2. ROOMS TABLE (for multiplayer matchmaking)
create table if not exists public.rooms (
  id uuid primary key default gen_random_uuid(),
  player1_id uuid references auth.users(id) on delete cascade,
  player1_name text,
  player2_id uuid references auth.users(id) on delete cascade,
  player2_name text,
  status text default 'waiting',  -- waiting | playing | done | rematch
  board text default '["","","","","","","","",""]',
  turn text default 'X',
  winner text,  -- 'X' | 'O' | 'draw' | null
  created_at timestamptz default now()
);

-- 3. RPC FUNCTION to safely increment a stat column
create or replace function public.increment_stat(user_id uuid, col_name text)
returns void language plpgsql security definer as $$
begin
  if col_name = 'wins' then
    update public.profiles set wins = wins + 1 where id = user_id;
  elsif col_name = 'losses' then
    update public.profiles set losses = losses + 1 where id = user_id;
  elsif col_name = 'draws' then
    update public.profiles set draws = draws + 1 where id = user_id;
  end if;
end;
$$;

-- 4. ROW LEVEL SECURITY
alter table public.profiles enable row level security;
alter table public.rooms enable row level security;

-- Profiles: anyone can read, only owner can write
create policy "Public profiles are viewable by everyone"
  on public.profiles for select using (true);

create policy "Users can insert their own profile"
  on public.profiles for insert with check (auth.uid() = id);

create policy "Users can update their own profile"
  on public.profiles for update using (auth.uid() = id);

-- Rooms: authenticated users can read/write
create policy "Authenticated users can read rooms"
  on public.rooms for select using (auth.role() = 'authenticated');

create policy "Authenticated users can insert rooms"
  on public.rooms for insert with check (auth.role() = 'authenticated');

create policy "Authenticated users can update rooms"
  on public.rooms for update using (auth.role() = 'authenticated');

create policy "Players can delete their own rooms"
  on public.rooms for delete using (auth.uid() = player1_id or auth.uid() = player2_id);

-- 5. REALTIME — enable on both tables
alter publication supabase_realtime add table public.profiles;
alter publication supabase_realtime add table public.rooms;

-- ============================================================
-- Done! Now paste your Supabase URL and anon key into supabase.js
-- ============================================================
