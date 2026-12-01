import { Suspense } from "react";
import Link from "next/link";
import { notFound, redirect } from "next/navigation";
import { connection } from "next/server";
import { createClient } from "@/lib/supabase/server";
import { buildReport } from "@/lib/report";
import ScoreBar from "@/components/ScoreBar";
import FeedbackCard from "@/components/FeedbackCard";

const ROUND_NAMES = { 1: "Fundamentals", 2: "Intermediate", 3: "Advanced" };

function textColor(percentage) {
  if (percentage >= 75) return "text-green-600";
  if (percentage >= 60) return "text-amber-600";
  return "text-red-600";
}

function TopicList({ title, items, emptyText, titleClass }) {
  return (
    <div className="rounded-xl border border-slate-200 bg-white p-5">
      <h3 className={`font-semibold ${titleClass}`}>{title}</h3>
      {items.length === 0 ? (
        <p className="mt-2 text-sm text-slate-500">{emptyText}</p>
      ) : (
        <ul className="mt-3 space-y-3">
          {items.map((t) => (
            <li key={t.topic}>
              <ScoreBar label={t.topic} value={t.percentage} />
            </li>
          ))}
        </ul>
      )}
    </div>
  );
}

async function ReportContent({ params }) {
  await connection();
  const { attemptId } = await params;
  const supabase = await createClient();

  const { data: attempt } = await supabase
    .from("interview_attempts")
    .select("id, mode, status, completed_at, languages(name, slug)")
    .eq("id", attemptId)
    .maybeSingle();

  if (!attempt) notFound();

  // Only finished interviews have a report
  if (attempt.status !== "completed") {
    redirect(`/interview/attempt/${attemptId}`);
  }

  const { data: answers } = await supabase
    .from("user_answers")
    .select(
      "id, question_order, answer_text, answer_source, questions(round, topic, difficulty, question_text)"
    )
    .eq("attempt_id", attemptId)
    .order("question_order");

  const { data: evals } = await supabase
    .from("evaluation_results")
    .select(
      "user_answer_id, score, correctness_score, understanding_score, explanation_score, correct_points, missing_concepts, incorrect_info, suggestions, improved_answer"
    )
    .eq("attempt_id", attemptId);

  const evalById = new Map((evals ?? []).map((e) => [e.user_answer_id, e]));

  // If anything is not evaluated yet, go finish the evaluation first
  const incomplete = (answers ?? []).some((a) => !evalById.has(a.id));
  if (!answers || answers.length === 0 || incomplete) {
    redirect(`/interview/attempt/${attemptId}`);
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

  const language = attempt.languages;
  const dateText = new Date(attempt.completed_at).toLocaleDateString("en-GB", {
    day: "numeric",
    month: "long",
    year: "numeric",
    timeZone: "UTC",
  });

  return (
    <div className="mx-auto max-w-4xl px-4 py-12">
      <Link href="/dashboard" className="text-sm text-indigo-600 hover:underline">
        ← Back to dashboard
      </Link>
      <h1 className="mt-4 text-3xl font-bold">{language.name} Interview Report</h1>
      <p className="mt-1 text-slate-600">
        {attempt.mode === "mock" ? "Mock Interview" : "Practice Mode"} · {dateText}
      </p>

      {/* Total */}
      <div className="mt-8 grid gap-4 sm:grid-cols-2">
        <div className="rounded-xl border border-slate-200 bg-white p-6 text-center shadow-sm">
          <p className="text-sm text-slate-500">Total score</p>
          <p className="mt-1 text-4xl font-bold text-indigo-600">
            {report.totalPoints.toFixed(1)}/{report.totalPossible}
          </p>
        </div>
        <div className="rounded-xl border border-slate-200 bg-white p-6 text-center shadow-sm">
          <p className="text-sm text-slate-500">Overall</p>
          <p className={`mt-1 text-4xl font-bold ${textColor(report.percentage)}`}>
            {report.percentage.toFixed(2)}%
          </p>
        </div>
      </div>

      {/* Rounds */}
      <h2 className="mt-12 text-2xl font-bold">Round-wise scores</h2>
      <div className="mt-4 grid gap-4 sm:grid-cols-3">
        {report.rounds.map((r) => (
          <div
            key={r.round}
            className="rounded-xl border border-slate-200 bg-white p-5"
          >
            <p className="text-sm text-slate-500">
              Round {r.round}: {ROUND_NAMES[r.round]}
            </p>
            <p className="mt-1 text-2xl font-bold">
              {r.points.toFixed(1)}/{r.possible}
            </p>
            <div className="mt-3">
              <ScoreBar label="Score" value={r.percentage} />
            </div>
          </div>
        ))}
      </div>

      {/* Skills */}
      <h2 className="mt-12 text-2xl font-bold">Skills</h2>
      <div className="mt-4 space-y-4 rounded-xl border border-slate-200 bg-white p-5">
        <ScoreBar label="Technical Knowledge" value={report.technicalKnowledge} />
        <ScoreBar label="Answer Quality" value={report.answerQuality} />
        <p className="text-xs text-slate-500">
          Technical Knowledge combines correctness and conceptual understanding.
          Answer Quality reflects how clearly you explained your answers.
        </p>
      </div>

      {/* Strengths and weak topics */}
      <h2 className="mt-12 text-2xl font-bold">Strengths and weak topics</h2>
      <div className="mt-4 grid gap-4 md:grid-cols-2">
        <TopicList
          title="Strengths (75% or higher)"
          titleClass="text-green-700"
          items={report.strong}
          emptyText="No strong topics yet. Keep practising and they will show up here."
        />
        <TopicList
          title="Weak topics (below 60%)"
          titleClass="text-red-700"
          items={report.weak}
          emptyText="No weak topics in this interview. Nice work."
        />
      </div>

      {/* AI recommendations: coming in 8B */}
      <h2 className="mt-12 text-2xl font-bold">AI recommendations</h2>
      <div className="mt-4 rounded-xl border border-dashed border-slate-300 bg-white p-6 text-center text-sm text-slate-500">
        Personalized recommendations are coming in the next step.
      </div>

      {/* Every answer with feedback */}
      <h2 className="mt-12 text-2xl font-bold">Your answers and feedback</h2>
      <p className="mt-1 text-sm text-slate-500">Click a question to open it.</p>
      <div className="mt-4 space-y-3">
        {answers.map((a) => {
          const e = evalById.get(a.id);
          return (
            <details
              key={a.id}
              className="rounded-xl border border-slate-200 bg-white"
            >
              <summary className="flex cursor-pointer flex-wrap items-center justify-between gap-2 px-5 py-4">
                <span className="min-w-0 flex-1 font-medium">
                  Q{a.question_order}. {a.questions.question_text}
                </span>
                <span className={`text-sm font-semibold ${textColor(e.score * 10)}`}>
                  {e.score}/10
                </span>
              </summary>
              <div className="border-t border-slate-200 px-5 py-4">
                <p className="text-xs uppercase tracking-wide text-slate-500">
                  Round {a.questions.round} · {a.questions.topic} ·{" "}
                  {a.questions.difficulty}
                  {a.answer_source === "voice" ? " · spoken answer" : ""}
                </p>
                <p className="mt-3 text-sm font-semibold">Your answer</p>
                <p className="mt-1 whitespace-pre-wrap rounded-lg bg-slate-50 p-3 text-sm text-slate-700">
                  {a.answer_text || "No answer submitted."}
                </p>
                <div className="mt-4">
                  <FeedbackCard result={e} />
                </div>
              </div>
            </details>
          );
        })}
      </div>

      {/* Actions */}
      <div className="mt-12 flex flex-wrap gap-3">
        <Link
          href={`/interview/${language.slug}`}
          className="rounded-lg bg-indigo-600 px-6 py-3 font-semibold text-white hover:bg-indigo-700"
        >
          Try {language.name} again
        </Link>
        <Link
          href="/dashboard"
          className="rounded-lg border border-slate-300 px-6 py-3 font-semibold text-slate-700 hover:bg-slate-50"
        >
          Back to dashboard
        </Link>
      </div>
    </div>
  );
}

export default function ReportPage({ params }) {
  return (
    <Suspense
      fallback={<p className="px-4 py-12 text-center text-slate-500">Loading...</p>}
    >
      <ReportContent params={params} />
    </Suspense>
  );
}