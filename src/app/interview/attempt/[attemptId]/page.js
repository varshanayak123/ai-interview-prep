import { Suspense } from "react";
import Link from "next/link";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";

async function AttemptContent({ params }) {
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
    .select("question_order, questions(round, topic)")
    .eq("attempt_id", attemptId)
    .order("question_order");

  const roundCounts = {};
  for (const row of answers ?? []) {
    const round = row.questions?.round;
    roundCounts[round] = (roundCounts[round] || 0) + 1;
  }

  return (
    <div className="mx-auto max-w-3xl px-4 py-12">
      <h1 className="text-3xl font-bold">{attempt.languages?.name} interview created</h1>
      <ul className="mt-4 space-y-1 text-slate-700">
        <li>Mode: {attempt.mode}</li>
        <li>Status: {attempt.status}</li>
        <li>
          Timer:{" "}
          {attempt.timer_seconds ? `${attempt.timer_seconds / 60} min` : "none"}
        </li>
        <li>Total questions: {answers?.length ?? 0}</li>
        {[1, 2, 3].map((r) => (
          <li key={r}>
            Round {r}: {roundCounts[r] || 0} questions
          </li>
        ))}
      </ul>

      <div className="mt-8 rounded-xl border border-dashed border-slate-300 bg-white p-8 text-center text-slate-500">
        The question screen is coming in the next step (5D).
      </div>

      <Link href="/dashboard" className="mt-6 inline-block text-indigo-600 hover:underline">
        ← Back to dashboard
      </Link>
    </div>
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