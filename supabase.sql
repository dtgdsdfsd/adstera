-- ViralHub24 Supabase Database Schema
-- Run this in Supabase Dashboard -> SQL Editor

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

alter table public.settings enable row level security;
alter table public.categories enable row level security;
alter table public.videos enable row level security;

drop policy if exists "Allow public read settings" on public.settings;
create policy "Allow public read settings" on public.settings for select using (true);

drop policy if exists "Allow public write settings" on public.settings;
create policy "Allow public write settings" on public.settings for all using (true) with check (true);

drop policy if exists "Allow public read categories" on public.categories;
create policy "Allow public read categories" on public.categories for select using (true);

drop policy if exists "Allow public write categories" on public.categories for all using (true) with check (true);

drop policy if exists "Allow public read videos" on public.videos;
create policy "Allow public read videos" on public.videos for select using (true);

drop policy if exists "Allow public write videos" on public.videos for all using (true) with check (true);

grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on table public.settings to anon, authenticated;
grant select, insert, update, delete on table public.categories to anon, authenticated;
grant select, insert, update, delete on table public.videos to anon, authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;
