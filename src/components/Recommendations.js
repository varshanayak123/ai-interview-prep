"use client";

import { useEffect, useRef, useState } from "react";
import { getRecommendations } from "@/app/report/actions";

export default function Recommendations({ attemptId, initialSummary }) {
  const [summary, setSummary] = useState(initialSummary);
  const [loading, setLoading] = useState(!initialSummary);
  const [error, setError] = useState("");
  const startedRef = useRef(false);

  async function load() {
    setLoading(true);
    setError("");
    const result = await getRecommendations(attemptId);
    setLoading(false);
    if (result?.error) {
      setError(result.error);
      return;
    }
    setSummary(result.summary);
  }

  // First visit: generate automatically
  useEffect(() => {
    if (initialSummary || startedRef.current) return;
    startedRef.current = true;
    load();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  if (loading) {
    return (
      <div className="mt-4 rounded-xl bg-indigo-50 p-6 text-center text-sm text-indigo-700">
        Preparing your personalized recommendations...
      </div>
    );
  }

  if (error) {
    return (
      <div className="mt-4 rounded-xl bg-red-50 p-6 text-sm text-red-700">
        <p>{error}</p>
        <button
          onClick={load}
          className="mt-3 rounded-lg bg-indigo-600 px-5 py-2 font-semibold text-white hover:bg-indigo-700"
        >
          Try again
        </button>
      </div>
    );
  }

  if (!summary) return null;

  return (
    <div className="mt-4 rounded-xl border border-slate-200 bg-white p-6">
      <p className="leading-relaxed text-slate-700">{summary.overall_feedback}</p>

      <h3 className="mt-5 font-semibold">What to do next</h3>
      <ol className="mt-2 list-decimal space-y-2 pl-5 text-sm text-slate-700">
        {summary.recommendations.map((item, i) => (
          <li key={i}>{item}</li>
        ))}
      </ol>

      {summary.focus_topics?.length > 0 && (
        <div className="mt-5">
          <h3 className="font-semibold">Practise these first</h3>
          <div className="mt-2 flex flex-wrap gap-2">
            {summary.focus_topics.map((topic) => (
              <span
                key={topic}
                className="rounded-full bg-indigo-100 px-3 py-1 text-sm font-medium text-indigo-700"
              >
                {topic}
              </span>
            ))}
          </div>
        </div>
      )}

      <p className="mt-5 text-xs text-slate-400">
        AI-generated advice based on this interview.
      </p>
    </div>
  );
}