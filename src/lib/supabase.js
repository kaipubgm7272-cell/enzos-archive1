import { createClient } from "@supabase/supabase-js";

// Pull out just the project origin, so stray text around the URL (quotes, a
// "NAME=" prefix, a trailing path) doesn't stop the client from starting.
const url = (import.meta.env.VITE_SUPABASE_URL || "").match(/https?:\/\/[a-z0-9.-]+(:\d+)?/i)?.[0];
const key = (import.meta.env.VITE_SUPABASE_ANON_KEY || "").trim();

function connect() {
  if (!url || !key) return null;
  try {
    return createClient(url, key);
  } catch (error) {
    // The storefront still works with demo products, so never let this blank the page.
    console.error("Supabase is misconfigured:", error.message);
    return null;
  }
}

// Public browser credentials are expected here. Never put a service-role key in frontend code.
export const supabase = connect();
