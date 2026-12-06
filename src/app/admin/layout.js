import { Suspense } from "react";
import Link from "next/link";
import { connection } from "next/server";
import { requireAdmin } from "@/lib/admin";

const adminLinks = [
  { href: "/admin", label: "Dashboard" },
  { href: "/admin/languages", label: "Languages" },
  { href: "/admin/questions", label: "Questions" },
  { href: "/admin/users", label: "Users" },
];

async function AdminGate({ children }) {
  await connection();
  await requireAdmin();

  return (
    <>
      <nav className="flex flex-wrap items-center gap-2 border-b border-slate-200 pb-4">
        <span className="mr-2 rounded bg-slate-900 px-2 py-1 text-xs font-semibold uppercase tracking-wide text-white">
          Admin
        </span>
        {adminLinks.map((link) => (
          <Link
            key={link.href}
            href={link.href}
            className="rounded-lg px-3 py-1.5 text-sm font-medium text-slate-700 hover:bg-slate-100"
          >
            {link.label}
          </Link>
        ))}
      </nav>
      <div className="mt-8">{children}</div>
    </>
  );
}

export default function AdminLayout({ children }) {
  return (
    <div className="mx-auto max-w-6xl px-4 py-10">
      <Suspense
        fallback={<p className="py-12 text-center text-slate-500">Loading...</p>}
      >
        <AdminGate>{children}</AdminGate>
      </Suspense>
    </div>
  );
}