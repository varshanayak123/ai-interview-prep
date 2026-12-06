"use server";

import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { evaluateWithGemini, EvaluationError } from "@/lib/gemini";
import { DAILY_AI_EVALUATIONS, DAILY_AI_EVALUATIONS_GLOBAL } from "@/lib/limits";

const RESULT_FIELDS =
  "score, correctness_score, understanding_score, explanation_score, correct_points, missing_concepts, incorrect_info, suggestions, improved_answer";

export async function evaluateAnswer(attemptId, questionId) {
  // 1. Who is asking? (checked with the user's own login)
  const supabase = await createClient();
  const { data: auth } = await supabase.auth.getClaims();
  if (!auth?.claims) return { error: "Please log in again." };

  // 2. Does this answer belong to them? (Row Level Security enforces it)
  const { data: row } = await supabase
    .from("user_answers")
    .select(
      "id, answer_text, answer_source, submitted_at, interview_attempts(mode, status, languages(name))"
    )
    .eq("attempt_id", attemptId)
    .eq("question_id", questionId)
    .maybeSingle();

  if (!row || !row.submitted_at) return { error: "Answer not found." };

  const attempt = row.interview_attempts;

  // Mock interview feedback stays hidden until the interview is finished
  if (attempt.mode === "mock" && attempt.status !== "completed") {
    return { error: "Mock interview feedback is available after you finish." };
  }

  // 3. Already evaluated? Return the saved result (no second AI call)
  const { data: existing } = await supabase
    .from("evaluation_results")
    .select(RESULT_FIELDS)
    .eq("user_answer_id", row.id)
    .maybeSingle();

  if (existing) return { result: existing };

  // 4. Server-only: read the answer key
  const admin = createAdminClient();
  const { data: question } = await admin
    .from("questions")
    .select("question_text, topic, difficulty, expected_concepts, evaluation_criteria")
    .eq("id", questionId)
    .single();

  if (!question) return { error: "Question not found." };

  // 5. Evaluate (skipped answers score 0 without calling the AI)
  const answer = (row.answer_text ?? "").trim();
  let evaluation;

  if (!answer) {
    evaluation = {
      correctness_score: 0,
      understanding_score: 0,
      explanation_score: 0,
      score: 0,
      correct_points: [],
      missing_concepts: question.expected_concepts.slice(0, 5),
      incorrect_info: [],
      suggestions: [
        "Try to attempt every question. Even a partial answer shows your thinking.",
      ],
      improved_answer: "",
      model: "none (skipped)",
    };
  } else {
    // NEW: daily limit on real AI evaluations
    const since = new Date(Date.now() - 24 * 60 * 60 * 1000).toISOString();
    const { count: usedToday } = await admin
      .from("evaluation_results")
      .select("id, interview_attempts!inner(user_id)", {
        count: "exact",
        head: true,
      })
      .eq("interview_attempts.user_id", auth.claims.sub)
      .neq("model", "none (skipped)")
      .gte("created_at", since);

        if ((usedToday ?? 0) >= DAILY_AI_EVALUATIONS) {
      return {
        error:
          "You have reached the daily limit for AI feedback. Please try again tomorrow.",
      };
    }

    const { count: usedByEveryone } = await admin
      .from("evaluation_results")
      .select("id", { count: "exact", head: true })
      .neq("model", "none (skipped)")
      .gte("created_at", since);

    if ((usedByEveryone ?? 0) >= DAILY_AI_EVALUATIONS_GLOBAL) {
      return {
        error:
          "AI feedback is very busy today and has reached its daily limit. Please try again tomorrow.",
      };
    }

    try {
      evaluation = await evaluateWithGemini({
        language: attempt.languages?.name ?? "",
        topic: question.topic,
        difficulty: question.difficulty,
        question: question.question_text,
        expectedConcepts: question.expected_concepts,
        criteria: question.evaluation_criteria,
        answer,
        answerSource: row.answer_source,
      });
    } catch (err) {
      if (err instanceof EvaluationError) return { error: err.message };
      console.error("Unexpected evaluation error:", err);
      return { error: "Something went wrong while evaluating. Please try again." };
    }
  }

  // 6. Save (only the server can write this table)
  const { data: saved, error } = await admin
    .from("evaluation_results")
    .insert({
      user_answer_id: row.id,
      attempt_id: attemptId,
      ...evaluation,
    })
    .select(RESULT_FIELDS)
    .single();

  if (error) {
    // Double click: someone else saved it first, so return that one
    if (error.code === "23505") {
      const { data: again } = await admin
        .from("evaluation_results")
        .select(RESULT_FIELDS)
        .eq("user_answer_id", row.id)
        .single();
      if (again) return { result: again };
    }
    console.error("Could not save evaluation:", error.message);
    return { error: "Could not save your feedback. Please try again." };
  }

  return { result: saved };
}