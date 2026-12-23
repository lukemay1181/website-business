-- Run in a NEW Supabase project. This stores only business-workspace records.
create table if not exists public.website_business_records (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null default auth.uid(),
  kind text not null check (kind in ('business','activity','project','payment','expense','request')),
  data jsonb not null check (jsonb_typeof(data) = 'object'),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists website_business_owner_kind_idx on public.website_business_records(owner_id,kind);
alter table public.website_business_records enable row level security;
revoke all on public.website_business_records from public, anon, authenticated;
grant select, insert, update, delete on public.website_business_records to authenticated;
create policy "Owner can select" on public.website_business_records for select to authenticated using ((select auth.uid())=owner_id);
create policy "Owner can insert" on public.website_business_records for insert to authenticated with check ((select auth.uid())=owner_id);
create policy "Owner can update" on public.website_business_records for update to authenticated using ((select auth.uid())=owner_id) with check ((select auth.uid())=owner_id);
create policy "Owner can delete" on public.website_business_records for delete to authenticated using ((select auth.uid())=owner_id);
