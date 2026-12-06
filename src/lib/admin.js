import "server-only";
import { notFound, redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";

// Returns { userId } if the logged-in user is an admin, otherwise null.
// Use this inside server actions.
export async function getAdmin() {
  const supabase = await createClient();
  const { data } = await supabase.auth.getClaims();
  const claims = data?.claims;
  if (!claims) return null;

  const { data: profile } = await supabase
    .from("profiles")
    .select("role")
    .eq("id", claims.sub)
    .maybeSingle();

  if (profile?.role !== "admin") return null;
  return { userId: claims.sub };
}

// Use this at the top of every admin PAGE.
// Logged out -> login. Logged in but not admin -> 404.
export async function requireAdmin() {
  const supabase = await createClient();
  const { data } = await supabase.auth.getClaims();
  if (!data?.claims) redirect("/login");

  const admin = await getAdmin();
  if (!admin) notFound();
  return admin;
}