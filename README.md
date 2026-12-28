# ViralHub24 — Supabase Edition (v5)

## Files Included
- `index.html` — Main video portal (Supabase-connected, shows your exact image/video with Play icon overlay that opens the configured click link, plus Official Telegram, ভিডিও দেখুন, Open Video, and কিভাবে ভিডিও দেখবেন buttons)
- `admin.html` — Admin Panel (Default main links, per-post link overrides, auto random title/views if left blank, Supabase Storage upload, password change)
- `supabase-config.js` — Pre-filled with your Supabase Project URL and Publishable key
- `supabase.sql` — Run this in Supabase Dashboard -> SQL Editor

## Setup
1. Open Supabase Dashboard -> **SQL Editor**, paste `supabase.sql`, and click **Run**.
2. (Optional) In Supabase **Storage**, create a **Public** bucket named `media` for direct image/video uploads from `admin.html`.
3. Upload `index.html`, `admin.html`, and `supabase-config.js` to your GitHub Pages repository root.
4. Open `admin.html`, login with default password `Ronyvai08`, and configure your default links!
