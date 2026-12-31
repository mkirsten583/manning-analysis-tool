-- Manning Analysis Tool: run once in Supabase > SQL Editor (safe to run again).
-- Stores only positional data (area, crew, position, roster codes). No names or employee IDs are ever read or stored.
create table if not exists public.ib_manning_sets (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  label text not null,
  roster_from date,
  roster_file text,
  manning_file text,
  roster jsonb not null,
  manning jsonb not null,
  created_at timestamptz not null default now()
);
alter table public.ib_manning_sets enable row level security;
revoke all on public.ib_manning_sets from anon;
grant select, insert, update, delete on public.ib_manning_sets to authenticated;
drop policy if exists "own manning sets: read" on public.ib_manning_sets;
create policy "own manning sets: read" on public.ib_manning_sets for select to authenticated using (user_id = (select auth.uid()));
drop policy if exists "own manning sets: add" on public.ib_manning_sets;
create policy "own manning sets: add" on public.ib_manning_sets for insert to authenticated with check (user_id = (select auth.uid()));
drop policy if exists "own manning sets: change" on public.ib_manning_sets;
create policy "own manning sets: change" on public.ib_manning_sets for update to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
drop policy if exists "own manning sets: delete" on public.ib_manning_sets;
create policy "own manning sets: delete" on public.ib_manning_sets for delete to authenticated using (user_id = (select auth.uid()));
