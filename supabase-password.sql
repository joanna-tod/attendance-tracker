create or replace function public.check_pass() returns boolean
language sql stable as $$
  select encode(sha256(convert_to(coalesce(current_setting('request.headers', true)::json->>'x-site-pass', ''), 'utf8')), 'hex') = '4111fa122895db5348415055e86ab016a3c75fa6bc2da1b9d80e2a301f1e5a67'
$$;
grant execute on function public.check_pass() to anon;

drop policy if exists "open read" on public.attendance;
drop policy if exists "open insert" on public.attendance;
drop policy if exists "open update" on public.attendance;
drop policy if exists "open delete" on public.attendance;
drop policy if exists "pass read" on public.attendance;
drop policy if exists "pass insert" on public.attendance;
drop policy if exists "pass update" on public.attendance;
drop policy if exists "pass delete" on public.attendance;

create policy "pass read" on public.attendance for select to anon using (public.check_pass());
create policy "pass insert" on public.attendance for insert to anon with check (public.check_pass());
create policy "pass update" on public.attendance for update to anon using (public.check_pass()) with check (public.check_pass());
create policy "pass delete" on public.attendance for delete to anon using (public.check_pass());
