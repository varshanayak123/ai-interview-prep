"use client";

import { useActionState } from "react";
import { startWeakAreaPractice } from "@/app/interview/weak";

export default function PracticeWeakAreasForm({ languageSlug }) {
  const [state, formAction, pending] = useActionState(startWeakAreaPractice, {
    error: null,
  });

  return (
    <form
      action={formAction}
      className="mt-10 rounded-xl border border-slate-200 bg-white p-5"
    >
      <input type="hidden" name="language" value={languageSlug} />

      <h2 className="font-semibold">Practice your weak areas</h2>
      <p className="mt-1 text-sm text-slate-600">
        A short Practice session of up to 10 questions from the topics where
        you scored lowest in this language, based on your past interviews.
      </p>

      {state?.error && <p className="mt-3 text-sm text-red-600">{state.error}</p>}

      <button
        type="submit"
        disabled={pending}
        className="mt-4 rounded-lg border border-indigo-600 px-5 py-2 font-semibold text-indigo-600 hover:bg-indigo-50 disabled:opacity-60"
      >
        {pending ? "Preparing..." : "Practice Weak Areas"}
      </button>
    </form>
  );
}