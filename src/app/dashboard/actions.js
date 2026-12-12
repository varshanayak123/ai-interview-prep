"use server";

import { revalidatePath } from "next/cache";
import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

async function currentUserId() {
  const supabase = await createClient();
  const { data } = await supabase.auth.getClaims();
  return data?.claims?.sub ?? null;
}

// Delete one attempt (and, by cascade, its answers, scores and report)
export async function deleteAttempt(prevState, formData) {
  const userId = await currentUserId();
  if (!userId) return { error: "Please log in again." };

  const id = String(formData.get("id") ?? "");
  if (!UUID.test(id)) return { error: "Invalid attempt." };

  const admin = createAdminClient();
  const { error } = await admin
    .from("interview_attempts")
    .delete()
    .eq("id", id)
    .eq("user_id", userId); // you can only delete your own

  if (error) {
    console.error("deleteAttempt failed:", error.message);
    return { error: "Could not delete this attempt." };
  }

  revalidatePath("/dashboard");
  revalidatePath("/my-performance");
  return { error: null };
}

// Delete the whole history of the logged-in user
export async function deleteAllHistory() {
  const userId = await currentUserId();
  if (!userId) return { error: "Please log in again." };

  const admin = createAdminClient();
  const { error } = await admin
    .from("interview_attempts")
    .delete()
    .eq("user_id", userId);

  if (error) {
    console.error("deleteAllHistory failed:", error.message);
    return { error: "Could not clear your history." };
  }

  revalidatePath("/dashboard");
  revalidatePath("/my-performance");
  return { error: null };
}