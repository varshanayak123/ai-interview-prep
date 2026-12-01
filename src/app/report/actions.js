"use server";

import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { buildReport } from "@/lib/report";
import { generateRecommendations } from "@/lib/recommendations";
import { EvaluationError } from "@/lib/gemini";

export async function getRecommendations(attemptId) {
  // 1. Who is asking?
  const supabase = await createClient();
  const { data: auth } = await supabase.auth.getClaims();
  const claims = auth?.claims;
  if (!claims) return { error: "Please log in again." };

  // 2. Is this their finished attempt? (Row Level Security enforces ownership)
  const { data: attempt } = await supabase
    .from("interview_attempts")
    .select("id, status, ai_summary, languages(name)")
    .eq("id", attemptId)
    .maybeSingle();

  if (!attempt || attempt.status !== "completed") {
    return { error: "Report not found." };
  }

  // 3. Already generated? Return the saved one (no AI call)
  if (attempt.ai_summary) return { summary: attempt.ai_summary };

  // 4. Collect scores
  const { data: answers } = await supabase
    .from("user_answers")
    .select("id, questions(round, topic)")
    .eq("attempt_id", attemptId);

  const { data: evals } = await supabase
    .from("evaluation_results")
    .select(
      "user_answer_id, score, correctness_score, understanding_score, explanation_score, missing_concepts, incorrect_info"
    )
    .eq("attempt_id", attemptId);

  const evalById = new Map((evals ?? []).map((e) => [e.user_answer_id, e]));

  if (!answers || answers.length === 0 || answers.some((a) => !evalById.has(a.id))) {
    return { error: "Please finish the evaluation first." };
  }

  const report = buildReport(
    answers.map((a) => {
      const e = evalById.get(a.id);
      return {
        round: a.questions.round,
        topic: a.questions.topic,
        score: e.score,
        correctness: e.correctness_score,
        understanding: e.understanding_score,
        explanation: e.explanation_score,
      };
    })
  );

  // The 10 weakest answers (below 7/10) and what was missing in them
  const gaps = answers
    .map((a) => {
      const e = evalById.get(a.id);
      return {
        topic: a.questions.topic,
        score: e.score,
        missing: (e.missing_concepts ?? []).slice(0, 3),
        incorrect: (e.incorrect_info ?? []).slice(0, 2),
      };
    })
    .filter((g) => g.score < 7)
    .sort((a, b) => a.score - b.score)
    .slice(0, 10);

  // 5. Ask the AI
  let summary;
  try {
    summary = await generateRecommendations({
      language: attempt.languages?.name ?? "",
      report,
      gaps,
    });
  } catch (err) {
    if (err instanceof EvaluationError) return { error: err.message };
    console.error("Unexpected recommendation error:", err);
    return { error: "Something went wrong. Please try again." };
  }

  // 6. Save it (only the server can write this column)
  const admin = createAdminClient();
  const { error } = await admin
    .from("interview_attempts")
    .update({ ai_summary: summary })
    .eq("id", attemptId)
    .eq("user_id", claims.sub)
    .is("ai_summary", null);

  if (error) {
    console.error("Could not save recommendations:", error.message);
  }

  return { summary };
}