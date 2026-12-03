// app/my-performance/page.js
import { Suspense } from "react";
import Link from "next/link";
import { redirect } from "next/navigation";
import ScoreTrend from "@/components/ScoreTrend";           
import { connection } from "next/server";
import { createClient } from "@/lib/supabase/server";
import { computePerformance, computeBreakdown } from "@/lib/performance";

// CHECK THIS: your evaluation score scale (10 if scores are 0-10, 100 if 0-100)
const SCORE_MAX = 100;

function fmt(score) {
  if (score === null || score === undefined) return "—";
  return `${score.toFixed(1)} / ${SCORE_MAX}`;
}

function fmtDate(d) {
  if (!d) return "—";
  return new Date(d).toLocaleDateString("en-IN", {
    day: "numeric",
    month: "short",
    year: "numeric",
  });
}

// This is PerformanceContent: it loads the user's data and renders the page body
async function PerformanceContent() {
  await connection();
  const supabase = await createClient();

  const { data: claimsData } = await supabase.auth.getClaims();
  const claims = claimsData?.claims;
  if (!claims) redirect("/login");
  const userId = claims.sub;

  const { data: attempts } = await supabase
    .from("interview_attempts")
    .select("id, language_id, mode, status, started_at, completed_at")
    .eq("user_id", userId);

  const { data: languages } = await supabase.from("languages").select("id, name");

  const attemptIds = (attempts || []).map((a) => a.id);
  let evaluations = [];
  if (attemptIds.length > 0) {
    const { data } = await supabase
      .from("evaluation_results")
     .select("attempt_id, user_answer_id, score")
      .in("attempt_id", attemptIds);
    evaluations = data || [];
  }
  
    let answers = [];
  let questions = [];
  if (attemptIds.length > 0) {
    const { data: answerRows } = await supabase
      .from("user_answers")
      .select("id, question_id")
      .in("attempt_id", attemptIds);
    answers = answerRows || [];

    const questionIds = [...new Set(answers.map((a) => a.question_id))];
    if (questionIds.length > 0) {
      const { data: questionRows } = await supabase
        .from("questions")
        .select("id, round, topic")
        .in("id", questionIds);
      questions = questionRows || [];
    }
  }
  const { perRound, perTopic } = computeBreakdown(evaluations, answers, questions);
  const { summary, perLanguage, recent } = computePerformance(
    attempts || [],
    evaluations,
    languages || []
  );

  const cards = [
    { label: "Total interviews", value: summary.totalAttempts },
    { label: "Completed", value: summary.completedAttempts },
    { label: "Average score", value: fmt(summary.averageScore) },
    { label: "Best score", value: fmt(summary.bestScore) },
  ];

  return (
    <div className="space-y-10">
      {/* Summary cards */}
      <div className="grid grid-cols-2 gap-4 md:grid-cols-4">
        {cards.map((c) => (
          <div key={c.label} className="rounded-xl border border-gray-200 bg-white p-5 shadow-sm">
            <p className="text-sm text-gray-500">{c.label}</p>
            <p className="mt-1 text-2xl font-semibold text-gray-900">{c.value}</p>
          </div>
        ))}
      </div>

      {summary.totalAttempts === 0 && (
        <div className="rounded-xl border border-dashed border-gray-300 p-8 text-center">
          <p className="text-gray-600">You haven&apos;t taken any interviews yet.</p>
          <Link href="/dashboard" className="mt-3 inline-block font-medium text-blue-600 hover:underline">
            Start your first interview
          </Link>
        </div>
      )}
             {/* Score trend */}
      {summary.totalAttempts > 0 && (
        <section>
          <h2 className="mb-3 text-lg font-semibold text-gray-900">Score trend</h2>
          <ScoreTrend attempts={recent} scoreMax={SCORE_MAX} />
        </section>
      )}
       
             {/* By round */}
      {perRound.length > 0 && (
        <section>
          <h2 className="mb-3 text-lg font-semibold text-gray-900">By round</h2>
          <div className="overflow-x-auto rounded-xl border border-gray-200 bg-white">
            <table className="w-full text-left text-sm">
              <thead className="bg-gray-50 text-gray-500">
                <tr>
                  <th className="px-4 py-3 font-medium">Round</th>
                  <th className="px-4 py-3 font-medium">Answers evaluated</th>
                  <th className="px-4 py-3 font-medium">Average score</th>
                </tr>
              </thead>
              <tbody>
                {perRound.map((r) => (
                  <tr key={r.round} className="border-t border-gray-100">
                    <td className="px-4 py-3 font-medium text-gray-900">{r.name}</td>
                    <td className="px-4 py-3 text-gray-700">{r.answers}</td>
                    <td className="px-4 py-3 text-gray-700">{fmt(r.avgScore)}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </section>
      )}

      {/* Weak topics */}
      {perTopic.length > 0 && (
        <section>
          <h2 className="mb-1 text-lg font-semibold text-gray-900">Topics to improve</h2>
          <p className="mb-3 text-sm text-gray-500">Your lowest-scoring topics first.</p>
          <div className="overflow-x-auto rounded-xl border border-gray-200 bg-white">
            <table className="w-full text-left text-sm">
              <thead className="bg-gray-50 text-gray-500">
                <tr>
                  <th className="px-4 py-3 font-medium">Topic</th>
                  <th className="px-4 py-3 font-medium">Answers</th>
                  <th className="px-4 py-3 font-medium">Average score</th>
                </tr>
              </thead>
              <tbody>
                {perTopic.slice(0, 5).map((t) => (
                  <tr key={t.topic} className="border-t border-gray-100">
                    <td className="px-4 py-3 font-medium text-gray-900">{t.topic}</td>
                    <td className="px-4 py-3 text-gray-700">{t.answers}</td>
                    <td className="px-4 py-3 text-gray-700">{fmt(t.avgScore)}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </section>
      )}
      {/* Per-language */}
      {perLanguage.length > 0 && (
        <section>
          <h2 className="mb-3 text-lg font-semibold text-gray-900">By language</h2>
          <div className="overflow-x-auto rounded-xl border border-gray-200 bg-white">
            <table className="w-full text-left text-sm">
              <thead className="bg-gray-50 text-gray-500">
                <tr>
                  <th className="px-4 py-3 font-medium">Language</th>
                  <th className="px-4 py-3 font-medium">Attempts</th>
                  <th className="px-4 py-3 font-medium">Average score</th>
                </tr>
              </thead>
              <tbody>
                {perLanguage.map((l) => (
                  <tr key={l.name} className="border-t border-gray-100">
                    <td className="px-4 py-3 font-medium text-gray-900">{l.name}</td>
                    <td className="px-4 py-3 text-gray-700">{l.attempts}</td>
                    <td className="px-4 py-3 text-gray-700">{fmt(l.avgScore)}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </section>
      )}

      {/* Recent attempts */}
      {recent.length > 0 && (
        <section>
          <h2 className="mb-3 text-lg font-semibold text-gray-900">Recent attempts</h2>
          <div className="overflow-x-auto rounded-xl border border-gray-200 bg-white">
            <table className="w-full text-left text-sm">
              <thead className="bg-gray-50 text-gray-500">
                <tr>
                  <th className="px-4 py-3 font-medium">Date</th>
                  <th className="px-4 py-3 font-medium">Language</th>
                  <th className="px-4 py-3 font-medium">Mode</th>
                  <th className="px-4 py-3 font-medium">Score</th>
                  <th className="px-4 py-3 font-medium">Report</th>
                </tr>
              </thead>
              <tbody>
                {recent.map((a) => (
                  <tr key={a.id} className="border-t border-gray-100">
                    <td className="px-4 py-3 text-gray-700">{fmtDate(a.started_at)}</td>
                    <td className="px-4 py-3 text-gray-900">{a.languageName}</td>
                    <td className="px-4 py-3 capitalize text-gray-700">{a.mode}</td>
                    <td className="px-4 py-3 text-gray-700">{fmt(a.avgScore)}</td>
                    <td className="px-4 py-3">
                      <Link href={`/report/${a.id}`} className="text-blue-600 hover:underline">
                        View
                      </Link>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </section>
      )}
    </div>
  );
}

export default function MyPerformancePage() {
  return (
    <main className="mx-auto max-w-5xl px-4 py-10">
      <h1 className="mb-1 text-3xl font-bold text-gray-900">My Performance</h1>
      <p className="mb-8 text-gray-600">Your personal progress across all interviews.</p>
      <Suspense fallback={<p className="text-gray-500">Loading your performance…</p>}>
        <PerformanceContent />
      </Suspense>
    </main>
  );
}