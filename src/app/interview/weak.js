"use server";

import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";

export async function startWeakAreaPractice(prevState, formData) {
  const language = formData.get("language");

  const supabase = await createClient();

  const { data: attemptId, error } = await supabase.rpc(
    "start_weak_area_practice",
    { p_language_slug: language, p_timer_seconds: null }
  );

  if (error) {
    return { error: error.message };
  }

  // redirect() must be called outside try/catch
  redirect(`/interview/attempt/${attemptId}`);
}