-- DICE STORE Supabase setup (run this entire file once in Supabase SQL Editor)
-- Includes products, admin-only write access, public image reads, admin uploads,
-- and shared brand settings used by the GitHub Pages frontend.

create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade
);
insert into public.admin_users (user_id)
values ('83eefbf7-d6a5-4eb2-ac41-3a2282249c31')
on conflict (user_id) do nothing;
alter table public.admin_users enable row level security;
grant select on public.admin_users to authenticated;
drop policy if exists "Admins can read own admin record" on public.admin_users;
create policy "Admins can read own admin record" on public.admin_users
  for select to authenticated using (user_id = auth.uid());

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  price integer not null default 0,
  description text not null default '',
  front_images text[] not null default '{}',
  back_images text[] not null default '{}',
  sort_order integer not null default 0,
  created_at timestamptz not null default now()
);
alter table public.products enable row level security;
grant select on public.products to anon, authenticated;
grant insert, update, delete on public.products to authenticated;
drop policy if exists "Anyone can view products" on public.products;
create policy "Anyone can view products" on public.products
  for select to anon, authenticated using (true);
drop policy if exists "Admins can insert products" on public.products;
create policy "Admins can insert products" on public.products for insert to authenticated
  with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));
drop policy if exists "Admins can update products" on public.products;
create policy "Admins can update products" on public.products for update to authenticated
  using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()))
  with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));
drop policy if exists "Admins can delete products" on public.products;
create policy "Admins can delete products" on public.products for delete to authenticated
  using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

create table if not exists public.store_settings (
  id text primary key,
  logo_url text,
  hero_url text,
  hero_title text,
  hero_copy text,
  about_text text,
  updated_at timestamptz not null default now()
);
alter table public.store_settings enable row level security;
grant select on public.store_settings to anon, authenticated;
grant insert, update on public.store_settings to authenticated;
drop policy if exists "DICE public can view store settings" on public.store_settings;
create policy "DICE public can view store settings" on public.store_settings
  for select to anon, authenticated using (true);
drop policy if exists "DICE admin can insert store settings" on public.store_settings;
create policy "DICE admin can insert store settings" on public.store_settings
  for insert to authenticated
  with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));
drop policy if exists "DICE admin can update store settings" on public.store_settings;
create policy "DICE admin can update store settings" on public.store_settings
  for update to authenticated
  using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()))
  with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

-- Bucket product-images must exist and be public for getPublicUrl() to work.
-- Public can view images; only the configured admin can upload/update/delete.
drop policy if exists "Public can view product image 16wiy3a_0" on storage.objects;
drop policy if exists "Public can view product image" on storage.objects;
drop policy if exists "Admin can upload product images 16wiy3a_0" on storage.objects;
drop policy if exists "Public can view product images" on storage.objects;
create policy "Public can view product images" on storage.objects
  for select to anon, authenticated using (bucket_id = 'product-images');
drop policy if exists "Admins can upload product images" on storage.objects;
create policy "Admins can upload product images" on storage.objects
  for insert to authenticated with check (
    bucket_id = 'product-images'
    and exists (select 1 from public.admin_users a where a.user_id = auth.uid())
  );
drop policy if exists "Admins can update product images" on storage.objects;
create policy "Admins can update product images" on storage.objects
  for update to authenticated
  using (bucket_id = 'product-images' and exists (select 1 from public.admin_users a where a.user_id = auth.uid()))
  with check (bucket_id = 'product-images' and exists (select 1 from public.admin_users a where a.user_id = auth.uid()));
drop policy if exists "Admins can delete product images" on storage.objects;
create policy "Admins can delete product images" on storage.objects
  for delete to authenticated
  using (bucket_id = 'product-images' and exists (select 1 from public.admin_users a where a.user_id = auth.uid()));
