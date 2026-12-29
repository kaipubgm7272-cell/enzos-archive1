-- Run in Supabase SQL Editor. Replace the admin email below with your own account email.
create table if not exists public.archive_products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  category text not null,
  price numeric(10,2) not null default 0,
  image text not null,
  affiliate_url text,
  kind text not null default 'affiliate' check (kind in ('affiliate','own')),
  tag text default 'New',
  brand text default 'ENZOS ARCHIVE',
  description text,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

alter table public.archive_products enable row level security;

-- Table privileges. Row level security below still decides which rows are allowed.
grant select on public.archive_products to anon, authenticated;
grant insert, update, delete on public.archive_products to authenticated;

-- Public visitors can only read active products.
drop policy if exists "Public can read active products" on public.archive_products;
create policy "Public can read active products"
on public.archive_products for select
to anon, authenticated
using (is_active = true);

-- Admin access is based on an explicit allowlist stored in app_metadata.
-- Set app_metadata.role = 'admin' for the authorised user using a trusted server/admin process.
drop policy if exists "Admins can manage products" on public.archive_products;
create policy "Admins can manage products"
on public.archive_products for all
to authenticated
using ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin')
with check ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');

-- IMPORTANT:
-- Do not set admin role from user-editable user_metadata.
-- Assign app_metadata.role = 'admin' only from Supabase Dashboard or a trusted server.
-- Configure payment, checkout, order records, stock and shipping before taking real orders.
