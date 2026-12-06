import { Suspense } from "react";
import Link from "next/link";
import { notFound } from "next/navigation";
import { connection } from "next/server";
import { requireAdmin } from "@/lib/admin";
import { createAdminClient } from "@/lib/supabase/admin";

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

function formatDate(value) {
  if (!value) return "Never";
  return new Date(value).toLocaleDateString("en-GB", {
    day: "numeric",
    month: "short",
    year: "numeric",
    timeZone: "UTC",
  });
}

function typeLabel(a) {
  if (a.kind === "weak_area") return "Weak-area practice";
  return a.mode === "mock" ? "Mock Interview" : "Practice";
}

async function UserDetailContent({ params }) {
  await connection();
  await requireAdmin();

  const { id } = await params;
  if (!UUID.test(id)) notFound();

  const admin = createAdminClient();

  const [userResult, profileResult, attemptsResult] = await Promise.all([
    admin.auth.admin.getUserById(id),
    admin.from("profiles").select("full_name, role").eq("id", id).maybeSingle(),
    admin
      .from("admin_attempt_stats")
      .select(
        "attempt_id, language_name, mode, kind, status, started_at, completed_at, answers_total, answers_submitted, evaluated, avg_score"
      )
      .eq("user_id", id)
      .order("started_at", { ascending: false })
      .limit(50),
  ]);

  const user = userResult.data?.user;
  if (!user) notFound();

  const attempts = attemptsResult.data ?? [];
  const completed = attempts.filter((a) => a.status === "completed").length;

  return (
    <div>
      <Link href="/admin/users" className="text-sm text-indigo-600 hover:underline">
        ← Back to users
      </Link>

      <h1 className="mt-4 text-3xl font-bold">
        {profileResult.data?.full_name || "Unnamed user"}
      </h1>
      <p className="mt-1 text-slate-600">{user.email}</p>

      <div className="mt-6 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        {[
          ["Role", profileResult.data?.role ?? "user"],
          ["Joined", formatDate(user.created_at)],
          ["Last sign-in", formatDate(user.last_sign_in_at)],
          ["Interviews", `${completed} done / ${attempts.length} started`],
        ].map(([label, value]) => (
          <div
            key={label}
            className="rounded-xl border border-slate-200 bg-white p-4 text-center"
          >
            <p className="text-xs text-slate-500">{label}</p>
            <p className="mt-1 font-semibold">{value}</p>
          </div>
        ))}
      </div>

      <h2 className="mt-10 text-xl font-bold">Interview attempts</h2>
      <p className="mt-1 text-xs text-slate-500">Showing the latest 50.</p>

      <div className="mt-3 overflow-x-auto rounded-xl border border-slate-200 bg-white">
        <table className="w-full text-left text-sm">
          <thead className="border-b border-slate-200 bg-slate-50 text-xs uppercase tracking-wide text-slate-500">
            <tr>
              <th className="px-4 py-3">Language</th>
              <th className="px-4 py-3">Type</th>
              <th className="px-4 py-3">Status</th>
              <th className="px-4 py-3">Started</th>
              <th className="px-4 py-3">Progress</th>
              <th className="px-4 py-3">Average score</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-slate-100">
            {attempts.length === 0 && (
              <tr>
                <td colSpan={6} className="px-4 py-6 text-center text-slate-500">
                  This user has not started any interviews.
                </td>
              </tr>
            )}
            {attempts.map((a) => (
              <tr key={a.attempt_id}>
                <td className="px-4 py-3 font-medium">{a.language_name}</td>
                <td className="px-4 py-3">{typeLabel(a)}</td>
                <td className="px-4 py-3">
                  {a.status === "completed" ? "Completed" : "In progress"}
                </td>
                <td className="px-4 py-3">{formatDate(a.started_at)}</td>
                <td className="px-4 py-3">
                  {a.answers_submitted} of {a.answers_total} answered
                </td>
                <td className="px-4 py-3">
                  {a.evaluated > 0 ? `${Number(a.avg_score).toFixed(1)}/10` : "Not evaluated"}
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
}

export default function AdminUserDetailPage({ params }) {
  return (
    <Suspense
      fallback={<p className="py-12 text-center text-slate-500">Loading...</p>}
    >
      <UserDetailContent params={params} />
    </Suspense>
  );
}