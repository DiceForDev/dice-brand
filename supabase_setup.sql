-- DICE STORE Supabase completion migration
-- Run once in Supabase SQL Editor after the products table and product-images bucket exist.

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
  for insert to authenticated with check (auth.uid() = '83eefbf7-d6a5-4eb2-ac41-3a2282249c31'::uuid);
drop policy if exists "DICE admin can update store settings" on public.store_settings;
create policy "DICE admin can update store settings" on public.store_settings
  for update to authenticated
  using (auth.uid() = '83eefbf7-d6a5-4eb2-ac41-3a2282249c31'::uuid)
  with check (auth.uid() = '83eefbf7-d6a5-4eb2-ac41-3a2282249c31'::uuid);

grant select on public.products to anon, authenticated;
grant insert, update, delete on public.products to authenticated;
drop policy if exists "Admin can insert products" on public.products;
create policy "Admin can insert products" on public.products
  for insert to authenticated with check (auth.uid() = '83eefbf7-d6a5-4eb2-ac41-3a2282249c31'::uuid);
drop policy if exists "Admin can update products" on public.products;
create policy "Admin can update products" on public.products
  for update to authenticated
  using (auth.uid() = '83eefbf7-d6a5-4eb2-ac41-3a2282249c31'::uuid)
  with check (auth.uid() = '83eefbf7-d6a5-4eb2-ac41-3a2282249c31'::uuid);
drop policy if exists "Admin can delete products" on public.products;
create policy "Admin can delete products" on public.products
  for delete to authenticated using (auth.uid() = '83eefbf7-d6a5-4eb2-ac41-3a2282249c31'::uuid);

-- Keep public image reads. Add UID-restricted uploads under the admin UID folder.
drop policy if exists "DICE admin can upload product images" on storage.objects;
create policy "DICE admin can upload product images" on storage.objects
  for insert to authenticated
  with check (
    bucket_id = 'product-images'
    and auth.uid() = '83eefbf7-d6a5-4eb2-ac41-3a2282249c31'::uuid
    and (storage.foldername(name))[1] = auth.uid()::text
  );
