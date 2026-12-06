import { Suspense } from "react";
import Link from "next/link";
import { connection } from "next/server";
import { requireAdmin } from "@/lib/admin";
import { createAdminClient } from "@/lib/supabase/admin";

const PER_PAGE = 20;

function formatDate(value) {
  if (!value) return "Never";
  return new Date(value).toLocaleDateString("en-GB", {
    day: "numeric",
    month: "short",
    year: "numeric",
    timeZone: "UTC",
  });
}

async function UsersContent({ searchParams }) {
  await connection();
  await requireAdmin();

  const sp = await searchParams;
  const page = Math.max(1, Number.parseInt(sp.page, 10) || 1);

  const admin = createAdminClient();

  const [listResult, countResult] = await Promise.all([
    admin.auth.admin.listUsers({ page, perPage: PER_PAGE }),
    admin.from("profiles").select("id", { count: "exact", head: true }),
  ]);

  if (listResult.error) {
    return (
      <p className="text-red-600">
        Could not load users: {listResult.error.message}
      </p>
    );
  }

  const users = listResult.data?.users ?? [];
  const ids = users.map((u) => u.id);

  const [profilesResult, statsResult] = await Promise.all([
    ids.length > 0
      ? admin.from("profiles").select("id, full_name, role").in("id", ids)
      : Promise.resolve({ data: [] }),
    ids.length > 0
      ? admin
          .from("admin_user_stats")
          .select("user_id, attempts_total, attempts_completed, last_attempt_at")
          .in("user_id", ids)
      : Promise.resolve({ data: [] }),
  ]);

  const profileById = new Map((profilesResult.data ?? []).map((p) => [p.id, p]));
  const statsById = new Map((statsResult.data ?? []).map((s) => [s.user_id, s]));

  return (
    <div>
      <h1 className="text-3xl font-bold">Manage Users</h1>
      <p className="mt-2 text-slate-600">
        {countResult.count ?? 0} registered users
      </p>

      <div className="mt-6 overflow-x-auto rounded-xl border border-slate-200 bg-white">
        <table className="w-full text-left text-sm">
          <thead className="border-b border-slate-200 bg-slate-50 text-xs uppercase tracking-wide text-slate-500">
            <tr>
              <th className="px-4 py-3">Name</th>
              <th className="px-4 py-3">Email</th>
              <th className="px-4 py-3">Role</th>
              <th className="px-4 py-3">Joined</th>
              <th className="px-4 py-3">Last sign-in</th>
              <th className="px-4 py-3">Interviews</th>
              <th className="px-4 py-3">Last activity</th>
              <th className="px-4 py-3"></th>
            </tr>
          </thead>
          <tbody className="divide-y divide-slate-100">
            {users.map((u) => {
              const profile = profileById.get(u.id);
              const stats = statsById.get(u.id);
              return (
                <tr key={u.id}>
                  <td className="px-4 py-3 font-medium">
                    {profile?.full_name || "—"}
                  </td>
                  <td className="px-4 py-3">{u.email}</td>
                  <td className="px-4 py-3">
                    <span
                      className={`rounded px-2 py-0.5 text-xs font-semibold ${
                        profile?.role === "admin"
                          ? "bg-slate-900 text-white"
                          : "bg-slate-100 text-slate-600"
                      }`}
                    >
                      {profile?.role ?? "user"}
                    </span>
                  </td>
                  <td className="px-4 py-3">{formatDate(u.created_at)}</td>
                  <td className="px-4 py-3">{formatDate(u.last_sign_in_at)}</td>
                  <td className="px-4 py-3">
                    {stats
                      ? `${stats.attempts_completed} done / ${stats.attempts_total} started`
                      : "None"}
                  </td>
                  <td className="px-4 py-3">
                    {formatDate(stats?.last_attempt_at)}
                  </td>
                  <td className="px-4 py-3">
                    <Link
                      href={`/admin/users/${u.id}`}
                      className="font-semibold text-indigo-600 hover:underline"
                    >
                      View
                    </Link>
                  </td>
                </tr>
              );
            })}
          </tbody>
        </table>
      </div>

      <div className="mt-4 flex items-center justify-between text-sm">
        {page > 1 ? (
          <Link
            href={`/admin/users?page=${page - 1}`}
            className="font-semibold text-indigo-600 hover:underline"
          >
            ← Previous
          </Link>
        ) : (
          <span />
        )}
        <span className="text-slate-500">Page {page}</span>
        {users.length === PER_PAGE ? (
          <Link
            href={`/admin/users?page=${page + 1}`}
            className="font-semibold text-indigo-600 hover:underline"
          >
            Next →
          </Link>
        ) : (
          <span />
        )}
      </div>
    </div>
  );
}

export default function AdminUsersPage({ searchParams }) {
  return (
    <Suspense
      fallback={<p className="py-12 text-center text-slate-500">Loading...</p>}
    >
      <UsersContent searchParams={searchParams} />
    </Suspense>
  );
}