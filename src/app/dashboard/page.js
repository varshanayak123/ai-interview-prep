import { Suspense } from "react";
import { redirect } from "next/navigation";
import { connection } from "next/server";
import ClearHistoryButton from "@/components/ClearHistoryButton";
import { createClient } from "@/lib/supabase/server";
import LanguageCard from "@/components/LanguageCard";
import RecentAttempts from "@/components/RecentAttempts";

async function DashboardContent() {
  await connection();
  const supabase = await createClient();

  // Verify the user on the server
  const { data } = await supabase.auth.getClaims();
  const claims = data?.claims;
  if (!claims) redirect("/login");

  const { data: profile } = await supabase
    .from("profiles")
    .select("full_name")
    .eq("id", claims.sub)
    .single();

  const { data: languages, error } = await supabase
    .from("languages")
    .select("id, name, slug, description")
    .order("sort_order");

  // ----- Recent attempts -----
  const { data: attempts } = await supabase
    .from("interview_attempts")
    .select("id, mode, status, started_at, languages(name)")
    .eq("user_id", claims.sub)
    .order("started_at", { ascending: false })
    .limit(10);

  const attemptIds = (attempts ?? []).map((a) => a.id);
  const scoreStats = {}; // attempt id -> { sum, count }
  const answeredCount = {}; // attempt id -> number of submitted answers

  if (attemptIds.length > 0) {
    const { data: evals } = await supabase
      .from("evaluation_results")
      .select("attempt_id, score")
      .in("attempt_id", attemptIds);

    for (const e of evals ?? []) {
      const s = (scoreStats[e.attempt_id] ??= { sum: 0, count: 0 });
      s.sum += e.score;
      s.count += 1;
    }

    const { data: answered } = await supabase
      .from("user_answers")
      .select("attempt_id")
      .in("attempt_id", attemptIds)
      .not("submitted_at", "is", null);

    for (const r of answered ?? []) {
      answeredCount[r.attempt_id] = (answeredCount[r.attempt_id] || 0) + 1;
    }
  }

  const recent = (attempts ?? []).map((a) => {
    const s = scoreStats[a.id];
    return {
      id: a.id,
      language: a.languages?.name ?? "",
      mode: a.mode,
      status: a.status,
      date: a.started_at,
      answered: answeredCount[a.id] || 0,
      evaluated: s ? s.count : 0,
      average: s ? s.sum / s.count : 0,
    };
  });

  return (
    <div className="mx-auto max-w-6xl px-4 py-12">
      <h1 className="text-3xl font-bold">
        Welcome, {profile?.full_name || claims.email}
      </h1>
      <p className="mt-2 text-slate-600">
        Choose a programming language to start your interview practice.
      </p>

      {error && (
        <p className="mt-8 text-red-600">
          Could not load languages: {error.message}
        </p>
      )}

      <div className="mt-8 grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
        {languages?.map((language) => (
          <LanguageCard key={language.id} language={language} />
        ))}
      </div>

            <div className="mt-14 flex flex-wrap items-center justify-between gap-3">
        <h2 className="text-2xl font-bold">Your recent attempts</h2>
        {recent.length > 0 && <ClearHistoryButton />}
      </div>
      
      <RecentAttempts attempts={recent} />
    </div>
  );
}

export default function DashboardPage() {
  return (
    <Suspense
      fallback={<p className="px-4 py-12 text-center text-slate-500">Loading...</p>}
    >
      <DashboardContent />
    </Suspense>
  );
}