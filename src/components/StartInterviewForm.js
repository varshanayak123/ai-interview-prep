"use client";

import { useActionState, useState } from "react";
import { startInterview } from "@/app/interview/actions";

const modes = [
  {
    value: "practice",
    title: "Practice Mode",
    text: "See your score and feedback right after every answer. Best for learning.",
  },
  {
    value: "mock",
    title: "Mock Interview",
    text: "No scores until the end, like a real interview. Full report afterwards.",
  },
];

const timerOptions = [
  { value: "", label: "No timer" },
  { value: "120", label: "2 minutes per question" },
  { value: "180", label: "3 minutes per question" },
  { value: "300", label: "5 minutes per question" },
  { value: "600", label: "10 minutes per question" },
];

export default function StartInterviewForm({ languageSlug }) {
  const [mode, setMode] = useState("practice");
  const [state, formAction, pending] = useActionState(startInterview, {
    error: null,
  });

  return (
    <form action={formAction} className="mt-8 space-y-6">
      <input type="hidden" name="language" value={languageSlug} />

      <fieldset>
        <legend className="font-semibold">Choose a mode</legend>
        <div className="mt-3 grid gap-4 sm:grid-cols-2">
          {modes.map((m) => (
            <label
              key={m.value}
              className={`cursor-pointer rounded-xl border p-4 ${
                mode === m.value
                  ? "border-indigo-500 bg-indigo-50"
                  : "border-slate-200 bg-white hover:border-indigo-300"
              }`}
            >
              <input
                type="radio"
                name="mode"
                value={m.value}
                checked={mode === m.value}
                onChange={() => setMode(m.value)}
                className="sr-only"
              />
              <span className="block font-semibold">{m.title}</span>
              <span className="mt-1 block text-sm text-slate-600">{m.text}</span>
            </label>
          ))}
        </div>
      </fieldset>

      <div>
        <label htmlFor="timer" className="font-semibold">
          Timer
        </label>
        <select
          id="timer"
          name="timer"
          defaultValue="300"
          className="mt-2 block w-full rounded-lg border border-slate-300 bg-white px-3 py-2 sm:w-72"
        >
          {timerOptions.map((option) => (
            <option key={option.value} value={option.value}>
              {option.label}
            </option>
          ))}
        </select>
        <p className="mt-1 text-sm text-slate-500">
          In Practice Mode the timer is only a guide. You can keep answering
          after it runs out.
        </p>
      </div>

      {state?.error && <p className="text-sm text-red-600">{state.error}</p>}

      <button
        type="submit"
        disabled={pending}
        className="rounded-lg bg-indigo-600 px-6 py-3 font-semibold text-white hover:bg-indigo-700 disabled:opacity-60"
      >
        {pending ? "Preparing your interview..." : "Start Interview"}
      </button>
    </form>
  );
}