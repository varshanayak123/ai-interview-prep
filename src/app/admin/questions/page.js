import { Suspense } from "react";
import Link from "next/link";
import { connection } from "next/server";
import { requireAdmin } from "@/lib/admin";
import { createAdminClient } from "@/lib/supabase/admin";
import DeleteQuestionButton from "@/components/admin/DeleteQuestionButton";

const PAGE_SIZE = 20;
const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const MIN_PER_ROUND = 15;

function buildHref(filters, page) {
  const sp = new URLSearchParams();
  if (filters.language) sp.set("language", filters.language);
  if (filters.round) sp.set("round", String(filters.round));
  if (filters.q) sp.set("q", filters.q);
  if (page > 1) sp.set("page", String(page));
  const qs = sp.toString();
  return qs ? `/admin/questions?${qs}` : "/admin/questions";
}

async function QuestionsContent({ searchParams }) {
  await connection();
  await requireAdmin();

  const sp = await searchParams;
  const language =
    typeof sp.language === "string" && UUID.test(sp.language) ? sp.language : "";
  const roundNumber = Number.parseInt(sp.round, 10);
  const round = [1, 2, 3].includes(roundNumber) ? roundNumber : 0;
  const q =
    typeof sp.q === "string"
      ? sp.q.replace(/[,()%*\\]/g, " ").trim().slice(0, 100)
      : "";
  const page = Math.max(1, Number.parseInt(sp.page, 10) || 1);
  const filters = { language, round, q };

  const admin = createAdminClient();

  let query = admin
    .from("questions")
    .select("id, round, topic, difficulty, question_text, is_active, languages(name)", {
      count: "exact",
    })
    .order("language_id")
    .order("round")
    .order("created_at");

  if (language) query = query.eq("language_id", language);
  if (round) query = query.eq("round", round);
  if (q) query = query.or(`topic.ilike.%${q}%,question_text.ilike.%${q}%`);

  const from = (page - 1) * PAGE_SIZE;

  const [questionsResult, languagesResult, countsResult] = await Promise.all([
    query.range(from, from + PAGE_SIZE - 1),
    admin.from("languages").select("id, name").order("sort_order"),
    admin.from("admin_question_counts").select("language_id, round, active_count"),
  ]);

  if (questionsResult.error) {
    return (
      <p className="text-red-600">
        Could not load questions: {questionsResult.error.message}
      </p>
    );
  }

  const languages = languagesResult.data ?? [];
  const questions = questionsResult.data ?? [];
  const total = questionsResult.count ?? 0;
  const lastPage = Math.max(1, Math.ceil(total / PAGE_SIZE));

  const activeByLanguage = {};
  for (const c of countsResult.data ?? []) {
    (activeByLanguage[c.language_id] ??= {})[c.round] = Number(c.active_count);
  }

  return (
    <div>
      <div className="flex flex-wrap items-center justify-between gap-3">
        <h1 className="text-3xl font-bold">Manage Questions</h1>
        <Link
          href="/admin/questions/new"
          className="rounded-lg bg-indigo-600 px-5 py-2 font-semibold text-white hover:bg-indigo-700"
        >
          + Add question
        </Link>
      </div>

      {/* Question bank health */}
      <div className="mt-6 rounded-xl border border-slate-200 bg-white p-5">
        <h2 className="font-semibold">Active questions per round</h2>
        <p className="mt-1 text-xs text-slate-500">
          An interview needs at least {MIN_PER_ROUND} active questions in each round.
        </p>
        <ul className="mt-3 space-y-1 text-sm">
          {languages.map((l) => (
            <li key={l.id}>
              <span className="inline-block w-28 font-medium">{l.name}</span>
              {[1, 2, 3].map((r) => {
                const n = activeByLanguage[l.id]?.[r] ?? 0;
                return (
                  <span
                    key={r}
                    className={`mr-4 ${
                      n < MIN_PER_ROUND ? "font-semibold text-red-600" : "text-slate-600"
                    }`}
                  >
                    Round {r}: {n}
                  </span>
                );
              })}
            </li>
          ))}
        </ul>
      </div>

      {/* Filters */}
      <form method="get" className="mt-6 flex flex-wrap items-end gap-3">
        <label className="text-sm font-medium">
          Language
          <select
            name="language"
            defaultValue={language}
            className="mt-1 block rounded-lg border border-slate-300 bg-white px-3 py-2 text-sm"
          >
            <option value="">All</option>
            {languages.map((l) => (
              <option key={l.id} value={l.id}>
                {l.name}
              </option>
            ))}
          </select>
        </label>
        <label className="text-sm font-medium">
          Round
          <select
            name="round"
            defaultValue={round || ""}
            className="mt-1 block rounded-lg border border-slate-300 bg-white px-3 py-2 text-sm"
          >
            <option value="">All</option>
            <option value="1">1</option>
            <option value="2">2</option>
            <option value="3">3</option>
          </select>
        </label>
        <label className="text-sm font-medium">
          Search
          <input
            name="q"
            defaultValue={q}
            placeholder="topic or text"
            className="mt-1 block rounded-lg border border-slate-300 bg-white px-3 py-2 text-sm"
          />
        </label>
        <button
          type="submit"
          className="rounded-lg bg-slate-800 px-5 py-2 text-sm font-semibold text-white hover:bg-slate-900"
        >
          Filter
        </button>
        <Link
          href="/admin/questions"
          className="py-2 text-sm font-medium text-slate-600 hover:underline"
        >
          Clear
        </Link>
      </form>

      <p className="mt-4 text-sm text-slate-500">
        {total} question{total === 1 ? "" : "s"} found
      </p>

      {/* List */}
      <ul className="mt-3 divide-y divide-slate-200 rounded-xl border border-slate-200 bg-white">
        {questions.length === 0 && (
          <li className="p-6 text-center text-sm text-slate-500">
            No questions match.
          </li>
        )}
        {questions.map((item) => (
          <li
            key={item.id}
            className="flex flex-wrap items-start justify-between gap-3 px-5 py-4"
          >
            <div className="min-w-0 flex-1">
              <p className="text-xs uppercase tracking-wide text-slate-500">
                {item.languages?.name} · Round {item.round} · {item.topic} ·{" "}
                {item.difficulty}
                {!item.is_active && (
                  <span className="ml-2 rounded bg-amber-100 px-2 py-0.5 font-semibold text-amber-700">
                    Hidden
                  </span>
                )}
              </p>
              <p className="mt-1 line-clamp-2 text-sm text-slate-800">
                {item.question_text}
              </p>
            </div>
            <div className="flex items-start gap-4">
              <Link
                href={`/admin/questions/${item.id}`}
                className="text-sm font-semibold text-indigo-600 hover:underline"
              >
                Edit
              </Link>
              <DeleteQuestionButton id={item.id} />
            </div>
          </li>
        ))}
      </ul>

      {/* Pagination */}
      {lastPage > 1 && (
        <div className="mt-4 flex items-center justify-between text-sm">
          {page > 1 ? (
            <Link href={buildHref(filters, page - 1)} className="font-semibold text-indigo-600 hover:underline">
              ← Previous
            </Link>
          ) : (
            <span />
          )}
          <span className="text-slate-500">
            Page {page} of {lastPage}
          </span>
          {page < lastPage ? (
            <Link href={buildHref(filters, page + 1)} className="font-semibold text-indigo-600 hover:underline">
              Next →
            </Link>
          ) : (
            <span />
          )}
        </div>
      )}
    </div>
  );
}

export default function AdminQuestionsPage({ searchParams }) {
  return (
    <Suspense
      fallback={<p className="py-12 text-center text-slate-500">Loading...</p>}
    >
      <QuestionsContent searchParams={searchParams} />
    </Suspense>
  );
}