import { Suspense } from "react";
import { notFound } from "next/navigation";
import { connection } from "next/server";
import { requireAdmin } from "@/lib/admin";
import { createAdminClient } from "@/lib/supabase/admin";
import QuestionForm from "@/components/admin/QuestionForm";

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

async function EditQuestionContent({ params }) {
  await connection();
  await requireAdmin();

  const { id } = await params;
  if (!UUID.test(id)) notFound();

  const admin = createAdminClient();
  const [questionResult, languagesResult] = await Promise.all([
    admin.from("questions").select("*").eq("id", id).maybeSingle(),
    admin.from("languages").select("id, name").order("sort_order"),
  ]);

  if (!questionResult.data) notFound();

  return (
    <div>
      <h1 className="text-3xl font-bold">Edit question</h1>
      <div className="mt-6">
        <QuestionForm
          languages={languagesResult.data ?? []}
          question={questionResult.data}
        />
      </div>
    </div>
  );
}

export default function EditQuestionPage({ params }) {
  return (
    <Suspense
      fallback={<p className="py-12 text-center text-slate-500">Loading...</p>}
    >
      <EditQuestionContent params={params} />
    </Suspense>
  );
}