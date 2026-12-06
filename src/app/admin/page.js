import { Suspense } from "react";
import { connection } from "next/server";
import { requireAdmin } from "@/lib/admin";
import { createAdminClient } from "@/lib/supabase/admin";

function StatCard({ label, value }) {
  return (
    <div className="rounded-xl border border-slate-200 bg-white p-6 text-center shadow-sm">
      <p className="text-sm text-slate-500">{label}</p>
      <p className="mt-1 text-4xl font-bold text-indigo-600">{value}</p>
    </div>
  );
}

async function AdminDashboardContent() {
  await connection();
  await requireAdmin();

  const admin = createAdminClient();

  const [users, completed, questions, languages] = await Promise.all([
    admin.from("profiles").select("id", { count: "exact", head: true }),
    admin
      .from("interview_attempts")
      .select("id", { count: "exact", head: true })
      .eq("status", "completed"),
    admin.from("questions").select("id", { count: "exact", head: true }),
    admin.from("languages").select("name, is_active").order("sort_order"),
  ]);

  const failed = [users, completed, questions, languages].find((r) => r.error);
  if (failed) {
    return (
      <p className="text-red-600">Could not load stats: {failed.error.message}</p>
    );
  }

  const activeLanguages = (languages.data ?? []).filter((l) => l.is_active);

  return (
    <div>
      <h1 className="text-3xl font-bold">Admin Dashboard</h1>

      <div className="mt-8 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        <StatCard label="Registered users" value={users.count ?? 0} />
        <StatCard label="Interviews completed" value={completed.count ?? 0} />
        <StatCard label="Total questions" value={questions.count ?? 0} />
        <StatCard label="Active languages" value={activeLanguages.length} />
      </div>

      <h2 className="mt-12 text-xl font-bold">Available languages</h2>
      <div className="mt-3 flex flex-wrap gap-2">
        {activeLanguages.map((l) => (
          <span
            key={l.name}
            className="rounded-full bg-indigo-100 px-3 py-1 text-sm font-medium text-indigo-700"
          >
            {l.name}
          </span>
        ))}
      </div>
    </div>
  );
}

export default function AdminDashboardPage() {
  return (
    <Suspense
      fallback={<p className="py-12 text-center text-slate-500">Loading...</p>}
    >
      <AdminDashboardContent />
    </Suspense>
  );
}