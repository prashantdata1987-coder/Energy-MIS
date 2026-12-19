-- Run this entire script in Supabase Dashboard > SQL Editor.
-- Creates monthly energy records, document metadata, a private file bucket and RLS policies.

create table if not exists public.energy_records (
  id uuid primary key default gen_random_uuid(),
  plant text not null check (plant in ('KCL Unit 1','KCL Unit 2','KCL Unit 3','Kanodia Cem Pvt Ltd','Hygiene Plus Pvt Ltd')),
  year integer not null check (year between 2000 and 2100),
  month integer not null check (month between 1 and 12),
  production_mt numeric(14,2) not null default 0,
  consumed_kwh numeric(16,2) not null default 0,
  solar_units numeric(16,2) not null default 0,
  oa_units numeric(16,2) not null default 0,
  solar_saving numeric(16,2) not null default 0,
  oa_saving numeric(16,2) not null default 0,
  other_saving numeric(16,2) not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique(plant, year, month)
);

create table if not exists public.documents (
  id uuid primary key default gen_random_uuid(),
  plant text not null check (plant in ('KCL Unit 1','KCL Unit 2','KCL Unit 3','Kanodia Cem Pvt Ltd','Hygiene Plus Pvt Ltd')),
  year integer not null check (year between 2000 and 2100),
  month integer not null check (month between 1 and 12),
  document_type text not null,
  file_name text not null,
  storage_path text not null unique,
  file_size bigint,
  created_at timestamptz not null default now()
);

alter table public.energy_records enable row level security;
alter table public.documents enable row level security;

-- Any authenticated user can access these tables. For the requested single-admin setup,
-- create only one Supabase Auth user and keep public sign-ups disabled in Auth settings.
drop policy if exists "authenticated users manage energy records" on public.energy_records;
create policy "authenticated users manage energy records" on public.energy_records
for all to authenticated using (true) with check (true);

drop policy if exists "authenticated users manage document metadata" on public.documents;
create policy "authenticated users manage document metadata" on public.documents
for all to authenticated using (true) with check (true);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('plant-documents', 'plant-documents', false, 26214400,
  array['application/pdf','application/vnd.ms-excel','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet','application/msword','application/vnd.openxmlformats-officedocument.wordprocessingml.document','image/jpeg','image/png'])
on conflict (id) do update set public=false, file_size_limit=26214400;

drop policy if exists "authenticated users manage plant documents" on storage.objects;
create policy "authenticated users manage plant documents" on storage.objects
for all to authenticated using (bucket_id = 'plant-documents') with check (bucket_id = 'plant-documents');
