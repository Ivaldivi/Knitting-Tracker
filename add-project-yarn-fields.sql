-- Run once in Supabase SQL Editor if projects already exist without these columns.

alter table public.projects add column if not exists pattern_size text not null default '';
alter table public.projects add column if not exists yarn_color text not null default '';
alter table public.projects add column if not exists lot_number text not null default '';