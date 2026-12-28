// Put your Supabase Project URL and Anon Key here
// Dashboard -> Project Settings -> API
const SUPABASE_URL = "https://ddglmhwvtjwnentdxjsr.supabase.co";
const SUPABASE_ANON_KEY = "sb_publishable_Pb_9cIL3aYlN1Zynf6zT1g_XFRooovl";
const SUPABASE_BUCKET = "media";

// Change this to your desired Admin Panel password
const ADMIN_PASSWORD = "admin123";

const supabaseClient =
  window.supabase && SUPABASE_URL.startsWith("http") && !SUPABASE_ANON_KEY.includes("YOUR_")
    ? window.supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY)
    : null;
