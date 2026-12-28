// Put your Supabase Project URL and Anon Key here
// Dashboard -> Project Settings -> API
const SUPABASE_URL = "YOUR_SUPABASE_PROJECT_URL";
const SUPABASE_ANON_KEY = "YOUR_SUPABASE_ANON_KEY";
const SUPABASE_BUCKET = "media";

const supabaseClient =
  window.supabase && SUPABASE_URL.startsWith("http") && !SUPABASE_ANON_KEY.includes("YOUR_")
    ? window.supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY)
    : null;
