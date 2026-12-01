"use client";

import { useEffect, useRef, useState } from "react";
import Link from "next/link";
import { evaluateAnswer } from "@/app/interview/evaluate";

const ROUND_NAMES = { 1: "Fundamentals", 2: "Intermediate", 3: "Advanced" };
const MAX_BUSY_RETRIES = 4;
const wait = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

export default function EvaluationProgress({
  attemptId,
  languageName,
  mode,
  done, // [{ round, score }] already evaluated
  pending, // [{ questionId, round }] still to evaluate
}) {
  const total = done.length + pending.length;

  const [scores, setScores] = useState(done);
  const [queue, setQueue] = useState(pending);
  const [status, setStatus] = useState(pending.length > 0 ? "running" : "done");
  const [message, setMessage] = useState("");
  const [error, setError] = useState("");
  const runningRef = useRef(false); // stops two loops running at once

  async function runQueue(items) {
    if (runningRef.current) return;
    runningRef.current = true;
    setStatus("running");
    setError("");

    const left = [...items];

    while (left.length > 0) {
      const item = left[0];
      let retries = 0;
      let result;

      while (true) {
        result = await evaluateAnswer(attemptId, item.questionId);
        if (!result?.error) break;

        const isBusy = result.error.includes("busy");
        if (isBusy && retries < MAX_BUSY_RETRIES) {
          retries += 1;
          setMessage(
            `The AI service is busy. Waiting 20 seconds, then retrying (${retries}/${MAX_BUSY_RETRIES})...`
          );
          await wait(20000);
          continue;
        }
        break;
      }

      if (result?.error) {
        setQueue([...left]);
        setError(result.error);
        setStatus("paused");
        setMessage("");
        runningRef.current = false;
        return;
      }

      setScores((prev) => [...prev, { round: item.round, score: result.result.score }]);
      left.shift();
      setQueue([...left]);
      setMessage("");
    }

    setStatus("done");
    runningRef.current = false;
  }

  // Start automatically when the page opens
  useEffect(() => {
    if (pending.length === 0) return;
    const id = setTimeout(() => runQueue(pending), 0);
    return () => clearTimeout(id);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  const completed = scores.length;
  const percent = total > 0 ? Math.round((completed / total) * 100) : 100;

  // ---------- Evaluating / paused ----------
  if (status !== "done") {
    return (
      <div className="mx-auto max-w-2xl px-4 py-16 text-center">
        <h1 className="text-3xl font-bold">Evaluating your interview</h1>
        <p className="mt-3 text-slate-600">
          The AI is reviewing your {languageName} answers. Keep this tab open.
        </p>

        <div className="mt-8 h-3 w-full rounded-full bg-slate-200">
          <div
            className="h-3 rounded-full bg-indigo-500 transition-all"
            style={{ width: `${percent}%` }}
          />
        </div>
        <p className="mt-2 text-sm text-slate-500">
          {completed} of {total} answers evaluated
        </p>

        {message && <p className="mt-4 text-sm text-amber-700">{message}</p>}

        {status === "paused" && (
          <div className="mt-6 rounded-lg bg-red-50 p-4 text-sm text-red-700">
            <p>{error}</p>
            <button
              onClick={() => runQueue(queue)}
              className="mt-3 rounded-lg bg-indigo-600 px-5 py-2 font-semibold text-white hover:bg-indigo-700"
            >
              Resume
            </button>
          </div>
        )}
      </div>
    );
  }

  // ---------- Summary ----------
  const average = (list) =>
    list.length > 0 ? list.reduce((sum, s) => sum + s.score, 0) / list.length : 0;

  return (
    <div className="mx-auto max-w-2xl px-4 py-16">
      <h1 className="text-center text-3xl font-bold">Interview evaluated 🎉</h1>
      <p className="mt-2 text-center text-slate-600">
        {languageName} · {mode === "mock" ? "Mock Interview" : "Practice Mode"}
      </p>

      <div className="mt-8 rounded-xl border border-slate-200 bg-white p-6 text-center shadow-sm">
        <p className="text-sm text-slate-500">Overall average</p>
        <p className="text-4xl font-bold text-indigo-600">
          {average(scores).toFixed(1)}/10
        </p>
      </div>

      <div className="mt-4 grid gap-4 sm:grid-cols-3">
        {[1, 2, 3].map((round) => {
          const list = scores.filter((s) => s.round === round);
          return (
            <div
              key={round}
              className="rounded-xl border border-slate-200 bg-white p-4 text-center"
            >
              <p className="text-xs text-slate-500">
                Round {round}: {ROUND_NAMES[round]}
              </p>
              <p className="mt-1 text-xl font-semibold">
                {average(list).toFixed(1)}/10
              </p>
            </div>
          );
        })}
      </div>

            <div className="mt-8 flex flex-wrap justify-center gap-3">
        <Link
          href={`/report/${attemptId}`}
          className="rounded-lg bg-indigo-600 px-6 py-3 font-semibold text-white hover:bg-indigo-700"
        >
          View full report →
        </Link>
        <Link
          href="/dashboard"
          className="rounded-lg border border-slate-300 px-6 py-3 font-semibold text-slate-700 hover:bg-slate-50"
        >
          Back to dashboard
        </Link>
      </div>
    </div>
  );
}