import { Suspense } from "react";
import { connection } from "next/server";
import { requireAdmin } from "@/lib/admin";
import { createAdminClient } from "@/lib/supabase/admin";
import QuestionForm from "@/components/admin/QuestionForm";

async function NewQuestionContent() {
  await connection();
  await requireAdmin();

  const admin = createAdminClient();
  const { data: languages } = await admin
    .from("languages")
    .select("id, name")
    .order("sort_order");

  return (
    <div>
      <h1 className="text-3xl font-bold">Add a question</h1>
      <div className="mt-6">
        <QuestionForm languages={languages ?? []} />
      </div>
    </div>
  );
}

export default function NewQuestionPage() {
  return (
    <Suspense
      fallback={<p className="py-12 text-center text-slate-500">Loading...</p>}
    >
      <NewQuestionContent />
    </Suspense>
  );
}