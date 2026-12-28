-- ViralHub24 Supabase Schema (v5)
-- Run this in Supabase Dashboard -> SQL Editor

create table if not exists public.settings (
  id int primary key default 1,
  brand_name text not null default 'ViralHub24',
  telegram_link text not null default 'https://t.me/+ZS2tJdtjyMEyMTI1',
  direct_link text not null default 'https://example.com/direct',
  open_video_link text not null default 'https://example.com/open',
  how_to_watch_link text not null default 'https://t.me/HowToWatchVideo1',
  video_click_link text not null default 'https://example.com/direct',
  admin_password text not null default 'Ronyvai08',
  per_page int not null default 12,
  updated_at timestamptz default now()
);

-- If upgrading an existing table, add new columns safely
alter table public.settings add column if not exists how_to_watch_link text not null default 'https://t.me/HowToWatchVideo1';
alter table public.settings add column if not exists video_click_link text not null default 'https://example.com/direct';

create table if not exists public.categories (
  id bigserial primary key,
  name text not null unique,
  sort_order int not null default 0
);

create table if not exists public.videos (
  id text primary key,
  title text not null,
  category text not null,
  duration text not null default '05:00',
  views text not null default '1.2K',
  likes int not null default 0,
  is_trending int not null default 0,
  time_label text not null default 'Just now',
  thumbnail text not null default '',
  video_url text default '',
  direct_link text default '',
  open_video_link text default '',
  telegram_link text default '',
  how_to_watch_link text default '',
  video_click_link text default '',
  created_at timestamptz default now()
);

alter table public.videos add column if not exists open_video_link text default '';
alter table public.videos add column if not exists how_to_watch_link text default '';
alter table public.videos add column if not exists video_click_link text default '';

insert into public.settings (id, brand_name, telegram_link, direct_link, open_video_link, how_to_watch_link, video_click_link, admin_password, per_page)
values (
  1,
  'ViralHub24',
  'https://t.me/+ZS2tJdtjyMEyMTI1',
  'https://example.com/direct',
  'https://example.com/open',
  'https://t.me/HowToWatchVideo1',
  'https://example.com/direct',
  'Ronyvai08',
  12
)
on conflict (id) do nothing;

insert into public.categories (name, sort_order) values
  ('Home', 1),
  ('Hot', 2),
  ('New', 3),
  ('Trending', 4),
  ('Desi Videos', 5),
  ('Hot Videos', 6),
  ('New Videos', 7),
  ('Premium', 8),
  ('All', 9)
on conflict (name) do nothing;

alter table public.settings enable row level security;
alter table public.categories enable row level security;
alter table public.videos enable row level security;

drop policy if exists "public_read_settings" on public.settings;
drop policy if exists "public_write_settings" on public.settings;
drop policy if exists "public_read_categories" on public.categories;
drop policy if exists "public_write_categories" on public.categories;
drop policy if exists "public_read_videos" on public.videos;
drop policy if exists "public_write_videos" on public.videos;

create policy "public_read_settings" on public.settings for select using (true);
create policy "public_write_settings" on public.settings for all using (true) with check (true);
create policy "public_read_categories" on public.categories for select using (true);
create policy "public_write_categories" on public.categories for all using (true) with check (true);
create policy "public_read_videos" on public.videos for select using (true);
create policy "public_write_videos" on public.videos for all using (true) with check (true);
