import { Suspense } from "react";
import Link from "next/link";
import { notFound } from "next/navigation";
import PracticeWeakAreasForm from "@/components/PracticeWeakAreasForm";
import { connection } from "next/server";
import { createClient } from "@/lib/supabase/server";
import StartInterviewForm from "@/components/StartInterviewForm";

async function LanguageContent({ params }) {
  await connection();
  const { language: slug } = await params;
  const supabase = await createClient();

  const { data: language } = await supabase
    .from("languages")
    .select("name, slug, description")
    .eq("slug", slug)
    .maybeSingle();

  if (!language) notFound();

  return (
    <div className="mx-auto max-w-3xl px-4 py-12">
      <Link href="/dashboard" className="text-sm text-indigo-600 hover:underline">
        ← Back to dashboard
      </Link>
      <h1 className="mt-4 text-3xl font-bold">{language.name} Interview</h1>
      <p className="mt-2 text-slate-600">{language.description}</p>

      <div className="mt-6 rounded-xl border border-slate-200 bg-white p-5 text-sm text-slate-600">
        <p className="font-semibold text-slate-800">What to expect</p>
        <p className="mt-1">
          3 rounds of 15 questions each (45 total): Fundamentals, Intermediate
          and Advanced. Questions are shuffled for every attempt.
        </p>
      </div>

      <StartInterviewForm languageSlug={language.slug} />
      <PracticeWeakAreasForm languageSlug={language.slug} />
    </div>
  );
}

export default function LanguagePage({ params }) {
  return (
    <Suspense
      fallback={<p className="px-4 py-12 text-center text-slate-500">Loading...</p>}
    >
      <LanguageContent params={params} />
    </Suspense>
  );
}