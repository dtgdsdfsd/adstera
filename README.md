# ViralHub24 — Supabase Edition

## Files Included
- `index.html` — Video portal frontend (reads from Supabase with localStorage fallback)
- `admin.html` — Admin panel (Thumbnail **Browse File Only**, optional MP4 upload, Categories, Links & Pagination)
- `supabase-config.js` — Put your Supabase Project URL and Anon Key here
- `supabase.sql` — Run once in Supabase SQL Editor to create tables & default categories/settings

## Setup Steps
1. Open **Supabase Dashboard** -> **SQL Editor** -> paste & run `supabase.sql`.
2. Open **Supabase Dashboard** -> **Storage** -> create a **Public** bucket named `media`.
3. Open **supabase-config.js** and replace `YOUR_SUPABASE_PROJECT_URL` and `YOUR_SUPABASE_ANON_KEY`.
4. Upload all files to your GitHub Pages / Netlify / Cloudflare Pages repo.
