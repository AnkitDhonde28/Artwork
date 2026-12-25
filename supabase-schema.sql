-- Run this in Supabase SQL Editor before using the artist admin.
create table if not exists public.artworks (
  id uuid primary key default gen_random_uuid(), title text not null,
  category text not null, description text default '', image_url text not null,
  storage_path text, created_at timestamptz not null default now()
);
alter table public.artworks enable row level security;
create policy "Anyone can view published artwork" on public.artworks for select using (true);
create policy "Signed-in artist can add artwork" on public.artworks for insert to authenticated with check (true);
create policy "Signed-in artist can update artwork" on public.artworks for update to authenticated using (true) with check (true);
create policy "Signed-in artist can delete artwork" on public.artworks for delete to authenticated using (true);
insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types)
values ('artworks','artworks',true,8388608,array['image/jpeg','image/png','image/webp']) on conflict (id) do nothing;
create policy "Public can view artwork images" on storage.objects for select using (bucket_id='artworks');
create policy "Signed-in artist can upload artwork images" on storage.objects for insert to authenticated with check (bucket_id='artworks');
create policy "Signed-in artist can update artwork images" on storage.objects for update to authenticated using (bucket_id='artworks') with check (bucket_id='artworks');
create policy "Signed-in artist can delete artwork images" on storage.objects for delete to authenticated using (bucket_id='artworks');

-- Add an optional display ratio for gallery layouts (safe to run on an existing project).
alter table public.artworks add column if not exists display_ratio text not null default 'auto';
