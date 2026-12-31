-- Manning Analysis Tool: roster with names, used by the leave reports. Run once in Supabase > SQL Editor (safe to run again).
-- One row per user; replaced each time a new roster is loaded. Row-level security: own row only.
create table if not exists public.ib_roster_people (
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  roster_file text,
  roster_from date,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.ib_roster_people enable row level security;
revoke all on public.ib_roster_people from anon;
grant select, insert, update, delete on public.ib_roster_people to authenticated;
drop policy if exists "own roster people: read" on public.ib_roster_people;
create policy "own roster people: read" on public.ib_roster_people for select to authenticated using (user_id = (select auth.uid()));
drop policy if exists "own roster people: add" on public.ib_roster_people;
create policy "own roster people: add" on public.ib_roster_people for insert to authenticated with check (user_id = (select auth.uid()));
drop policy if exists "own roster people: change" on public.ib_roster_people;
create policy "own roster people: change" on public.ib_roster_people for update to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
drop policy if exists "own roster people: delete" on public.ib_roster_people;
create policy "own roster people: delete" on public.ib_roster_people for delete to authenticated using (user_id = (select auth.uid()));
