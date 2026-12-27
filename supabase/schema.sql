-- Nytherix Staff Portal database schema (Supabase)
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  role text not null default 'applicant' check (role in ('applicant','admin'))
);

create table if not exists public.applications (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 2 and 80),
  phone text not null check (char_length(phone) between 7 and 20),
  age int not null check (age between 13 and 99),
  experience text not null check (char_length(experience) between 2 and 1200),
  reason text not null check (char_length(reason) between 2 and 1200),
  status text not null default 'pending' check (status in ('pending','accepted','rejected')),
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.applications enable row level security;

create or replace function public.is_admin()
returns boolean language sql stable security definer
set search_path = '' as $$
  select exists (
    select 1 from public.profiles
    where id = (select auth.uid()) and role = 'admin'
  );
$$;

drop policy if exists "Admins can read profiles" on public.profiles;
create policy "Admins can read profiles" on public.profiles
for select to authenticated using (public.is_admin());

drop policy if exists "Anyone can submit an application" on public.applications;
create policy "Anyone can submit an application" on public.applications
for insert to anon, authenticated with check (status = 'pending');

drop policy if exists "Admins can view applications" on public.applications;
create policy "Admins can view applications" on public.applications
for select to authenticated using (public.is_admin());

drop policy if exists "Admins can update applications" on public.applications;
create policy "Admins can update applications" on public.applications
for update to authenticated using (public.is_admin()) with check (public.is_admin());

-- After creating your admin user in Supabase Authentication, run:
-- insert into public.profiles (id, role)
-- values ('PASTE_ADMIN_AUTH_USER_UUID_HERE', 'admin');
--
-- Never expose a Supabase service_role key in frontend code or GitHub.
