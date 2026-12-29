import { createClient } from "@supabase/supabase-js";

const url = import.meta.env.VITE_SUPABASE_URL;
const key = import.meta.env.VITE_SUPABASE_ANON_KEY;

// Public browser credentials are expected here. Never put a service-role key in frontend code.
export const supabase = url && key ? createClient(url, key) : null;
