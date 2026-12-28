-- ViralHub24 Supabase Database Schema
-- Run this in Supabase Dashboard -> SQL Editor

-- 1. Settings Table
create table if not exists public.settings (
  id integer primary key default 1,
  brand_name text not null default 'ViralHub24',
  per_page integer not null default 12,
  telegram_link text default 'https://t.me/+ZS2tJdtjyMEyMTI1',
  direct_link text default '',
  open_video_link text default '',
  how_to_watch_link text default '',
  play_click_link text default '',
  updated_at timestamptz default now()
);

insert into public.settings (id, brand_name, per_page, telegram_link)
values (1, 'ViralHub24', 12, 'https://t.me/+ZS2tJdtjyMEyMTI1')
on conflict (id) do nothing;

-- 2. Categories Table
create table if not exists public.categories (
  id bigserial primary key,
  name text unique not null,
  created_at timestamptz default now()
);

insert into public.categories (name) values
  ('Home'),
  ('Hot'),
  ('New'),
  ('Trending'),
  ('Desi Videos'),
  ('Hot Videos'),
  ('New Videos'),
  ('Premium'),
  ('All')
on conflict (name) do nothing;

-- 3. Videos Table
create table if not exists public.videos (
  id text primary key,
  title text not null,
  category text not null default 'Hot',
  duration text default '05:00',
  views text default '1.0K',
  thumbnail text not null,
  video_url text default '',
  telegram_link text default '',
  direct_link text default '',
  open_video_link text default '',
  how_to_watch_link text default '',
  play_click_link text default '',
  is_trending boolean default false,
  created_at timestamptz default now()
);

-- Enable Row Level Security (RLS)
alter table public.settings enable row level security;
alter table public.categories enable row level security;
alter table public.videos enable row level security;

-- Public Read / Write Policies (For simple static admin panel)
create policy if not exists "Allow public read settings" on public.settings for select using (true);
create policy if not exists "Allow public write settings" on public.settings for all using (true) with check (true);

create policy if not exists "Allow public read categories" on public.categories for select using (true);
create policy if not exists "Allow public write categories" on public.categories for all using (true) with check (true);

create policy if not exists "Allow public read videos" on public.videos for select using (true);
create policy if not exists "Allow public write videos" on public.videos for all using (true) with check (true);

-- Storage Bucket Setup (Create a PUBLIC bucket named "media" in Supabase -> Storage)
-- Then run these policies if needed:
-- create policy "Public read media" on storage.objects for select using (bucket_id = 'media');
-- create policy "Public upload media" on storage.objects for insert with check (bucket_id = 'media');
-- create policy "Public delete media" on storage.objects for delete using (bucket_id = 'media');
