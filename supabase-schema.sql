-- Opportunity Hub SA: starter schema for a shared multi-user MVP.
-- Run in Supabase SQL Editor only after creating your own project.
create extension if not exists pgcrypto;
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  city text,
  province text,
  bio text,
  created_at timestamptz not null default now()
);
create table if not exists public.opportunities (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid references auth.users(id) on delete set null,
  title text not null,
  company text not null,
  category text not null check (category in ('Jobs','Training','Business')),
  location text not null,
  opportunity_type text,
  compensation text,
  description text not null,
  contact_email text,
  status text not null default 'pending' check (status in ('pending','approved','rejected','closed')),
  created_at timestamptz not null default now()
);
create table if not exists public.applications (
  id uuid primary key default gen_random_uuid(),
  opportunity_id uuid not null references public.opportunities(id) on delete cascade,
  applicant_id uuid not null references auth.users(id) on delete cascade,
  message text,
  status text not null default 'submitted',
  created_at timestamptz not null default now(),
  unique(opportunity_id, applicant_id)
);
create table if not exists public.saved_opportunities (
  user_id uuid not null references auth.users(id) on delete cascade,
  opportunity_id uuid not null references public.opportunities(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key(user_id, opportunity_id)
);
alter table public.profiles enable row level security;
alter table public.opportunities enable row level security;
alter table public.applications enable row level security;
alter table public.saved_opportunities enable row level security;
create policy "profiles visible to owner" on public.profiles for select using (auth.uid()=id);
create policy "profiles insert owner" on public.profiles for insert with check (auth.uid()=id);
create policy "profiles update owner" on public.profiles for update using (auth.uid()=id) with check (auth.uid()=id);
create policy "approved opportunities public" on public.opportunities for select using (status='approved' or auth.uid()=owner_id);
create policy "signed-in users submit listings for review" on public.opportunities for insert to authenticated with check (auth.uid()=owner_id and status='pending');
create policy "owners update own pending listings" on public.opportunities for update to authenticated using (auth.uid()=owner_id and status='pending') with check (auth.uid()=owner_id and status='pending');
create policy "applicants view own applications" on public.applications for select to authenticated using (auth.uid()=applicant_id);
create policy "applicants create own applications" on public.applications for insert to authenticated with check (auth.uid()=applicant_id);
create policy "users manage own saved items" on public.saved_opportunities for all to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id);
-- IMPORTANT: Add an admin-only moderation workflow before accepting public submissions.
-- Do not expose a service-role key in browser code.
