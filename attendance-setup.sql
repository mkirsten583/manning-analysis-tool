-- Manning Analysis Tool: employee attendance data (payroll, gate swipes, roster plan). Run once in Supabase > SQL Editor (safe to run again).
-- One row per user per part (meta, payroll, swipes, plan); replaced each time data is loaded. Own rows only.
create table if not exists public.ib_attendance (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  part text not null check (part in ('meta','payroll','swipes','plan')),
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, part)
);
alter table public.ib_attendance enable row level security;
revoke all on public.ib_attendance from anon;
grant select, insert, update, delete on public.ib_attendance to authenticated;
drop policy if exists "own attendance: read" on public.ib_attendance;
create policy "own attendance: read" on public.ib_attendance for select to authenticated using (user_id = (select auth.uid()));
drop policy if exists "own attendance: add" on public.ib_attendance;
create policy "own attendance: add" on public.ib_attendance for insert to authenticated with check (user_id = (select auth.uid()));
drop policy if exists "own attendance: change" on public.ib_attendance;
create policy "own attendance: change" on public.ib_attendance for update to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
drop policy if exists "own attendance: delete" on public.ib_attendance;
create policy "own attendance: delete" on public.ib_attendance for delete to authenticated using (user_id = (select auth.uid()));
