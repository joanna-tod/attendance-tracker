create table if not exists public.attendance (
  person_key text not null,
  person_name text not null,
  month text not null,
  entries jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (person_key, month)
);

alter table public.attendance enable row level security;

drop policy if exists "open read" on public.attendance;
drop policy if exists "open insert" on public.attendance;
drop policy if exists "open update" on public.attendance;
drop policy if exists "open delete" on public.attendance;

create policy "open read" on public.attendance for select to anon using (true);
create policy "open insert" on public.attendance for insert to anon with check (true);
create policy "open update" on public.attendance for update to anon using (true) with check (true);
create policy "open delete" on public.attendance for delete to anon using (true);

grant select, insert, update, delete on public.attendance to anon;
