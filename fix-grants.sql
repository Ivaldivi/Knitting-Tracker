-- Run once in Supabase SQL Editor if you already ran schema.sql before grants were added.
-- Fixes: "permission denied for table projects" right after sign-in.

grant usage on schema public to anon, authenticated, service_role;
grant select, insert, update, delete on table public.projects  to authenticated, service_role;
grant select, insert, update, delete on table public.sessions  to authenticated, service_role;
grant select, insert, update, delete on table public.app_state to authenticated, service_role;