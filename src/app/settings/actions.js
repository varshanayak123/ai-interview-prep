"use server";

import { redirect } from "next/navigation";
import { revalidatePath } from "next/cache";
import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";

export async function updateName(prevState, formData) {
  const name = String(formData.get("full_name") ?? "").trim();
  if (name.length < 1 || name.length > 80) {
    return { ok: false, error: "Name must be 1 to 80 characters." };
  }

  const supabase = await createClient();
  const { data } = await supabase.auth.getClaims();
  const claims = data?.claims;
  if (!claims) return { ok: false, error: "Please log in again." };

  // Allowed by our database rules: users may update only their own full_name
  const { error } = await supabase
    .from("profiles")
    .update({ full_name: name })
    .eq("id", claims.sub);

  if (error) {
    console.error("updateName failed:", error.message);
    return { ok: false, error: "Could not save your name." };
  }

  revalidatePath("/settings");
  revalidatePath("/dashboard");
  return { ok: true, error: null };
}

export async function deleteAccount(prevState, formData) {
  const confirmation = String(formData.get("confirm") ?? "").trim();
  if (confirmation !== "DELETE") {
    return { error: "Type DELETE (in capital letters) to confirm." };
  }

  const supabase = await createClient();
  const { data } = await supabase.auth.getClaims();
  const claims = data?.claims;
  if (!claims) return { error: "Please log in again." };

  const { data: profile } = await supabase
    .from("profiles")
    .select("role")
    .eq("id", claims.sub)
    .maybeSingle();

  if (profile?.role === "admin") {
    return {
      error:
        "Admin accounts cannot be deleted here. Change the role to user first.",
    };
  }

  // Server only: deleting the login account also removes all linked data
  const admin = createAdminClient();
  const { error } = await admin.auth.admin.deleteUser(claims.sub);

  if (error) {
    console.error("deleteAccount failed:", error.message);
    return {
      error: "Could not delete your account. Please try again or contact us.",
    };
  }

  // Clear the login cookies in this browser
  await supabase.auth.signOut({ scope: "local" });

  // redirect() must be called outside try/catch
  redirect("/");
}