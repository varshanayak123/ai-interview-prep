import "server-only";
import { createClient } from "@supabase/supabase-js";

// Bypasses Row Level Security. Use ONLY in server code, after checking the user.
export function createAdminClient() {
  return createClient(
    process.env.NEXT_PUBLIC_SUPABASE_URL,
    process.env.SUPABASE_SECRET_KEY,
    { auth: { persistSession: false, autoRefreshToken: false } }
  );
}