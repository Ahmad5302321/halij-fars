-- خلیج فارس: ساختار اولیه پنل مدیریت
-- این فایل را در Supabase SQL Editor اجرا کنید.
create extension if not exists pgcrypto;

create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create table if not exists public.requests (
  id uuid primary key default gen_random_uuid(),
  customer_name text not null check (char_length(customer_name) between 1 and 100),
  phone text not null check (char_length(phone) between 1 and 30),
  request_type text not null default 'راهنمای دریافت گزارش',
  status text not null default 'new' check (status in ('new','in_progress','done')),
  notes text not null default '' check (char_length(notes) <= 2000),
  created_at timestamptz not null default now()
);

alter table public.admin_users enable row level security;
alter table public.requests enable row level security;

create or replace function public.is_halijfars_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.admin_users a
    where a.user_id = (select auth.uid())
  );
$$;

revoke all on function public.is_halijfars_admin() from public;
grant execute on function public.is_halijfars_admin() to authenticated;

drop policy if exists "admins can read own admin record" on public.admin_users;
create policy "admins can read own admin record"
on public.admin_users for select to authenticated
using (user_id = (select auth.uid()));

drop policy if exists "admins manage requests" on public.requests;
create policy "admins manage requests"
on public.requests for all to authenticated
using (public.is_halijfars_admin())
with check (public.is_halijfars_admin());

grant select on public.admin_users to authenticated;
grant select, insert, update, delete on public.requests to authenticated;

-- پس از ساخت کاربر در Authentication > Users، شناسه UUID او را
-- از همان صفحه بردارید و دستور زیر را با UUID واقعی اجرا کنید:
-- insert into public.admin_users (user_id) values ('UUID-OF-ADMIN');
-- هرگز به کاربر عمومی اجازه INSERT در admin_users ندهید.
