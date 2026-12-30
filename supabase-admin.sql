create or replace function public.b64hdr(h text) returns text
language sql stable as $$
  select coalesce(nullif(current_setting('request.headers', true), '')::json->>h, '')
$$;

create or replace function public.dec(h text) returns text
language plpgsql stable as $$
declare v text := public.b64hdr(h);
begin
  if v = '' then return ''; end if;
  return convert_from(decode(v, 'base64'), 'utf8');
exception when others then return '';
end $$;

create or replace function public.check_admin() returns boolean
language sql stable as $$
  select lower(trim(public.dec('x-admin-name'))) = any (array['yoanna todorova'])
     and encode(sha256(convert_to(public.dec('x-admin-pass'), 'utf8')), 'hex') = '87fba0a77e856d167ce589f4dcf148ce54cc02ad642324d03341369f4596e826'
$$;
grant execute on function public.b64hdr(text), public.dec(text), public.check_admin() to anon;

drop policy if exists "pass read" on public.attendance;
create policy "pass read" on public.attendance for select to anon
  using (public.check_admin() or (public.check_pass() and person_key = public.dec('x-person')));
