"use server";

import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";

export async function startInterview(prevState, formData) {
  const language = formData.get("language");
  const mode = formData.get("mode");
  const timerValue = formData.get("timer");
  const timer = timerValue ? Number(timerValue) : null;

  const supabase = await createClient();

  const { data: attemptId, error } = await supabase.rpc("start_interview", {
    p_language_slug: language,
    p_mode: mode,
    p_timer_seconds: timer,
  });

  if (error) {
    return { error: error.message };
  }

  // redirect() must be called outside try/catch
  redirect(`/interview/attempt/${attemptId}`);
}

export async function submitAnswer({
  attemptId,
  questionId,
  answerText,
  answerSource,
  timeTakenSeconds,
}) {
  const text = String(answerText ?? "");
  if (text.length > 5000) {
    return { error: "Answer is too long (maximum 5000 characters)." };
  }

  const supabase = await createClient();

  const { error } = await supabase.rpc("submit_answer", {
    p_attempt_id: attemptId,
    p_question_id: questionId,
    p_answer_text: text,
    p_answer_source: answerSource === "voice" ? "voice" : "text",
    p_time_taken_seconds: Number.isFinite(timeTakenSeconds)
      ? Math.round(timeTakenSeconds)
      : 0,
  });

  if (error) return { error: error.message };
  return { ok: true };
}

export async function completeInterview(attemptId) {
  const supabase = await createClient();

  const { error } = await supabase.rpc("complete_interview", {
    p_attempt_id: attemptId,
  });

  if (error) return { error: error.message };
  return { ok: true };
}