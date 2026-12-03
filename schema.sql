-- Run this once in Supabase: SQL Editor -> New query -> paste -> Run.

create table projects (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  name text not null,
  yarn text not null default '',
  pattern_size text not null default '',
  yarn_color text not null default '',
  lot_number text not null default '',
  pattern_pdf text not null default '',
  created_at timestamptz not null default now()
);

create table sessions (
  id uuid primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  project_id uuid not null references projects(id) on delete cascade,
  start_at timestamptz not null,
  seconds int not null default 0,
  location text not null default '',
  what text not null default '',
  stopped_by text not null check (stopped_by in ('manual','auto')),
  photos text[] not null default '{}'
);

-- Running timer + settings, so the timer follows you between devices.
create table app_state (
  user_id uuid primary key default auth.uid() references auth.users on delete cascade,
  timer jsonb,
  max_min int not null default 120
);

-- Row level security: each signed-in user can only touch their own rows.
alter table projects  enable row level security;
alter table sessions  enable row level security;
alter table app_state enable row level security;

create policy "own rows" on projects  for all to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "own rows" on sessions  for all to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "own rows" on app_state for all to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());

-- Let signed-in users (and the service role) reach these tables through the Data API.
-- Without this, PostgREST returns: permission denied for table projects (42501).
grant usage on schema public to anon, authenticated, service_role;
grant select, insert, update, delete on table public.projects  to authenticated, service_role;
grant select, insert, update, delete on table public.sessions  to authenticated, service_role;
grant select, insert, update, delete on table public.app_state to authenticated, service_role;

-- Private photo bucket; files live under <your user id>/...
insert into storage.buckets (id, name, public) values ('photos', 'photos', false)
on conflict (id) do nothing;

create policy "own photos" on storage.objects for all to authenticated
  using (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text)
  with check (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text);
