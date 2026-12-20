-- Run this in Supabase Dashboard → SQL Editor.
-- This simple shared-room policy is convenient for a private invite URL,
-- but anyone who obtains the room URL can read/write that room.
-- Do not store sensitive information. For stronger privacy, add Supabase Auth
-- and restrict policies to authenticated users / room membership.
create table if not exists public.trip_workspaces (
  room_id text primary key,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.trip_workspaces enable row level security;
drop policy if exists "public room read" on public.trip_workspaces;
drop policy if exists "public room insert" on public.trip_workspaces;
drop policy if exists "public room update" on public.trip_workspaces;
create policy "public room read" on public.trip_workspaces for select to anon, authenticated using (true);
create policy "public room insert" on public.trip_workspaces for insert to anon, authenticated with check (true);
create policy "public room update" on public.trip_workspaces for update to anon, authenticated using (true) with check (true);
alter table public.trip_workspaces replica identity full;
do $$ begin
  alter publication supabase_realtime add table public.trip_workspaces;
exception when duplicate_object then null;
end $$;
