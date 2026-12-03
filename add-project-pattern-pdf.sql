-- Run once in Supabase SQL Editor if projects lack pattern PDF storage.

alter table public.projects add column if not exists pattern_pdf text not null default '';