import { Suspense } from "react";
import { notFound } from "next/navigation";
import { connection } from "next/server";
import { createClient } from "@/lib/supabase/server";
import InterviewRunner from "@/components/InterviewRunner";
import EvaluationProgress from "@/components/EvaluationProgress";

async function AttemptContent({ params }) {
  await connection();
  const { attemptId } = await params;
  const supabase = await createClient();

  const { data: attempt } = await supabase
    .from("interview_attempts")
    .select("id, mode, status, timer_seconds, languages(name)")
    .eq("id", attemptId)
    .maybeSingle();

  if (!attempt) notFound();

  const { data: answers } = await supabase
    .from("user_answers")
    .select(
      "id, question_id, question_order, submitted_at, questions(round, topic, difficulty, question_text)"
    )
    .eq("attempt_id", attemptId)
    .order("question_order");

  // Finished interview: evaluate whatever is not evaluated yet, then summarize
  if (attempt.status === "completed") {
    const { data: evals } = await supabase
      .from("evaluation_results")
      .select("user_answer_id, score")
      .eq("attempt_id", attemptId);

    const scoreByAnswer = new Map(
      (evals ?? []).map((e) => [e.user_answer_id, e.score])
    );

    const done = [];
    const pending = [];
    for (const row of answers ?? []) {
      const round = row.questions.round;
      if (scoreByAnswer.has(row.id)) {
        done.push({ round, score: scoreByAnswer.get(row.id) });
      } else {
        pending.push({ questionId: row.question_id, round });
      }
    }

    return (
      <EvaluationProgress
        attemptId={attempt.id}
        languageName={attempt.languages?.name ?? ""}
        mode={attempt.mode}
        done={done}
        pending={pending}
      />
    );
  }

  // Interview still in progress
  const items = (answers ?? []).map((row) => ({
    questionId: row.question_id,
    order: row.question_order,
    round: row.questions.round,
    topic: row.questions.topic,
    difficulty: row.questions.difficulty,
    text: row.questions.question_text,
    submitted: row.submitted_at !== null,
  }));

  return (
    <InterviewRunner
      attemptId={attempt.id}
      mode={attempt.mode}
      timerSeconds={attempt.timer_seconds}
      languageName={attempt.languages?.name ?? ""}
      items={items}
    />
  );
}

export default function AttemptPage({ params }) {
  return (
    <Suspense
      fallback={<p className="px-4 py-12 text-center text-slate-500">Loading...</p>}
    >
      <AttemptContent params={params} />
    </Suspense>
  );
}