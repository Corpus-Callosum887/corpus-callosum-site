-- Hello Faces launch list (v01, Dec 19, 2026)
-- Run once in Supabase: Dashboard -> SQL Editor -> New query -> paste -> Run.
-- The website can ADD an email through join_launch_list(), but nobody can read the list
-- from the website: row level security is on and there are no read policies.
-- To see sign-ups: Dashboard -> Table Editor -> launch_signups.

create table if not exists public.launch_signups (
  id          bigint generated always as identity primary key,
  email       text not null unique,
  source      text,
  created_at  timestamptz not null default now()
);

alter table public.launch_signups enable row level security;

create or replace function public.join_launch_list(p_email text, p_source text default 'direct')
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_email text := lower(trim(p_email));
begin
  if v_email is null or length(v_email) > 254 or v_email !~ '^[^@\s]+@[^@\s]+\.[^@\s]+$' then
    raise exception 'invalid email';
  end if;
  insert into public.launch_signups (email, source)
  values (v_email, left(coalesce(nullif(trim(p_source), ''), 'direct'), 40))
  on conflict (email) do nothing;
end;
$$;

revoke all on function public.join_launch_list(text, text) from public;
grant execute on function public.join_launch_list(text, text) to anon, authenticated;

-- Handy query: sign-ups by where they came from
-- select source, count(*) from public.launch_signups group by source order by 2 desc;
