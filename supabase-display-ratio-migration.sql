-- Run once in Supabase SQL Editor to support per-artwork display layouts.
alter table public.artworks
add column if not exists display_ratio text not null default 'auto';
