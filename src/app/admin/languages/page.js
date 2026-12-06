import { Suspense } from "react";
import { connection } from "next/server";
import { requireAdmin } from "@/lib/admin";
import { createAdminClient } from "@/lib/supabase/admin";
import LanguageForm from "@/components/admin/LanguageForm";

async function LanguagesContent() {
  await connection();
  await requireAdmin();

  const admin = createAdminClient();
  const [languagesResult, countsResult] = await Promise.all([
    admin
      .from("languages")
      .select("id, name, slug, description, sort_order, is_active")
      .order("sort_order"),
    admin.from("admin_question_counts").select("language_id, total"),
  ]);

  if (languagesResult.error) {
    return (
      <p className="text-red-600">
        Could not load languages: {languagesResult.error.message}
      </p>
    );
  }

  const totalByLanguage = {};
  for (const c of countsResult.data ?? []) {
    totalByLanguage[c.language_id] =
      (totalByLanguage[c.language_id] || 0) + Number(c.total);
  }

  return (
    <div>
      <h1 className="text-3xl font-bold">Manage Languages</h1>
      <p className="mt-2 text-slate-600">
        Untick Active to hide a language from students without deleting anything.
      </p>

      <h2 className="mt-8 text-xl font-bold">Add a language</h2>
      <div className="mt-3">
        <LanguageForm />
      </div>

      <h2 className="mt-10 text-xl font-bold">Existing languages</h2>
      <div className="mt-3 space-y-4">
        {languagesResult.data.map((language) => (
          <LanguageForm
            key={language.id}
            language={language}
            questionCount={totalByLanguage[language.id] || 0}
          />
        ))}
      </div>
    </div>
  );
}

export default function AdminLanguagesPage() {
  return (
    <Suspense
      fallback={<p className="py-12 text-center text-slate-500">Loading...</p>}
    >
      <LanguagesContent />
    </Suspense>
  );
}