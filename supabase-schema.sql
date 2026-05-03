-- Execute este arquivo no SQL Editor do Supabase.
-- Como ainda nao ha dados para preservar, ele recria a tabela images do zero.

drop table if exists public.images cascade;

create table public.images (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  url text not null,
  storage_path text not null,
  size text,
  dimensions text,
  created_at timestamptz not null default now()
);

create index images_user_created_at_idx
  on public.images (user_id, created_at desc);

alter table public.images enable row level security;

create policy "Users can read own images"
  on public.images for select
  to authenticated
  using (auth.uid() = user_id);

create policy "Users can insert own images"
  on public.images for insert
  to authenticated
  with check (auth.uid() = user_id);

create policy "Users can delete own images"
  on public.images for delete
  to authenticated
  using (auth.uid() = user_id);

insert into storage.buckets (id, name, public)
values ('images', 'images', true)
on conflict (id) do update set public = excluded.public;

drop policy if exists "Users can upload own files" on storage.objects;
create policy "Users can upload own files"
  on storage.objects for insert
  to authenticated
  with check (
    bucket_id = 'images'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

drop policy if exists "Users can read image files" on storage.objects;
create policy "Users can read image files"
  on storage.objects for select
  to anon, authenticated
  using (bucket_id = 'images');

drop policy if exists "Users can delete own files" on storage.objects;
create policy "Users can delete own files"
  on storage.objects for delete
  to authenticated
  using (
    bucket_id = 'images'
    and (storage.foldername(name))[1] = auth.uid()::text
  );
