"use client";

import Link from "next/link";
import { useActionState } from "react";
import { saveQuestion } from "@/app/admin/actions";

const inputClass =
  "mt-1 w-full rounded-lg border border-slate-300 bg-white px-3 py-2 text-sm outline-none focus:border-indigo-500";

export default function QuestionForm({ languages, question }) {
  const q = question ?? {};
  const [state, formAction, saving] = useActionState(saveQuestion, {
    error: null,
  });

  return (
    <form
      action={formAction}
      className="space-y-5 rounded-xl border border-slate-200 bg-white p-6"
    >
      {q.id && <input type="hidden" name="id" value={q.id} />}

      <div className="grid gap-4 sm:grid-cols-3">
        <label className="text-sm font-medium">
          Language
          <select
            name="language_id"
            required
            defaultValue={q.language_id ?? ""}
            className={inputClass}
          >
            <option value="" disabled>
              Choose...
            </option>
            {languages.map((l) => (
              <option key={l.id} value={l.id}>
                {l.name}
              </option>
            ))}
          </select>
        </label>

        <label className="text-sm font-medium">
          Round
          <select
            name="round"
            required
            defaultValue={q.round ?? 1}
            className={inputClass}
          >
            <option value={1}>Round 1: Fundamentals</option>
            <option value={2}>Round 2: Intermediate</option>
            <option value={3}>Round 3: Advanced / Job</option>
          </select>
        </label>

        <label className="text-sm font-medium">
          Difficulty
          <select
            name="difficulty"
            required
            defaultValue={q.difficulty ?? "medium"}
            className={inputClass}
          >
            <option value="easy">Easy</option>
            <option value="medium">Medium</option>
            <option value="hard">Hard</option>
          </select>
        </label>
      </div>

      <label className="block text-sm font-medium">
        Topic
        <input
          name="topic"
          required
          maxLength={80}
          defaultValue={q.topic ?? ""}
          className={inputClass}
        />
      </label>

      <label className="block text-sm font-medium">
        Question text
        <textarea
          name="question_text"
          required
          rows={4}
          maxLength={1000}
          defaultValue={q.question_text ?? ""}
          className={inputClass}
        />
      </label>

      <label className="block text-sm font-medium">
        Expected concepts (one per line)
        <textarea
          name="expected_concepts"
          required
          rows={6}
          defaultValue={(q.expected_concepts ?? []).join("\n")}
          className={inputClass}
        />
        <span className="mt-1 block text-xs font-normal text-slate-500">
          The AI uses these as the answer key. Students never see them.
        </span>
      </label>

      <label className="block text-sm font-medium">
        Evaluation criteria
        <textarea
          name="evaluation_criteria"
          rows={3}
          maxLength={1000}
          defaultValue={q.evaluation_criteria ?? ""}
          className={inputClass}
        />
        <span className="mt-1 block text-xs font-normal text-slate-500">
          What separates a strong answer from a weak one. Also hidden from students.
        </span>
      </label>

      <label className="flex items-center gap-2 text-sm font-medium">
        <input
          name="is_active"
          type="checkbox"
          defaultChecked={q.is_active ?? true}
          className="h-4 w-4"
        />
        Active (used in new interviews)
      </label>

      {state?.error && <p className="text-sm text-red-600">{state.error}</p>}

      <div className="flex flex-wrap gap-3">
        <button
          type="submit"
          disabled={saving}
          className="rounded-lg bg-indigo-600 px-6 py-2 font-semibold text-white hover:bg-indigo-700 disabled:opacity-60"
        >
          {saving ? "Saving..." : q.id ? "Save changes" : "Add question"}
        </button>
        <Link
          href="/admin/questions"
          className="rounded-lg border border-slate-300 px-6 py-2 font-semibold text-slate-700 hover:bg-slate-50"
        >
          Cancel
        </Link>
      </div>
    </form>
  );
}