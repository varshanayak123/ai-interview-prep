import { Suspense } from "react";
import { redirect } from "next/navigation";
import { connection } from "next/server";
import { createClient } from "@/lib/supabase/server";
import LanguageCard from "@/components/LanguageCard";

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