"use client";

import { useEffect, useRef, useState } from "react";
import { useRouter } from "next/navigation";
import { submitAnswer, completeInterview } from "@/app/interview/actions";
import { evaluateAnswer } from "@/app/interview/evaluate";
import FeedbackCard from "@/components/FeedbackCard";
import VoiceInput from "@/components/VoiceInput"; // NEW

const ROUND_NAMES = { 1: "Fundamentals", 2: "Intermediate", 3: "Advanced" };
const MAX_LENGTH = 5000;

function formatTime(totalSeconds) {
  const s = Math.abs(totalSeconds);
  const minutes = Math.floor(s / 60);
  return `${minutes}:${String(s % 60).padStart(2, "0")}`;
}

export default function InterviewRunner({
  attemptId,
  mode,
  timerSeconds,
  languageName,
  items,
}) {
  const router = useRouter();

  // Start at the first unanswered question (lets users resume)
  const firstOpen = items.findIndex((item) => !item.submitted);
  const [index, setIndex] = useState(firstOpen === -1 ? items.length : firstOpen);
  const [answer, setAnswer] = useState("");
  const [usedVoice, setUsedVoice] = useState(false); // NEW
  const [submitted, setSubmitted] = useState(false);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState("");
  const [secondsLeft, setSecondsLeft] = useState(timerSeconds);
  const [finished, setFinished] = useState(false);

  // AI feedback state (Practice Mode)
  const [feedback, setFeedback] = useState(null);
  const [evaluating, setEvaluating] = useState(false);
  const [evalError, setEvalError] = useState("");

  const startRef = useRef(Date.now()); // when this question was shown
  const busyRef = useRef(false); // blocks double submits
  const handlerRef = useRef(null); // latest submit function (for auto-submit)
  const autoTriedRef = useRef(-1); // last question where auto-submit was tried

  const current = items[index];

  // Countdown timer (based on real clock time, so it does not drift)
  useEffect(() => {
    if (!timerSeconds || submitted || !current) return;
    const id = setInterval(() => {
      const elapsed = Math.floor((Date.now() - startRef.current) / 1000);
      setSecondsLeft(timerSeconds - elapsed);
    }, 500);
    return () => clearInterval(id);
  }, [timerSeconds, submitted, current]);

  // Mock mode: auto-submit when time runs out
  useEffect(() => {
    if (
      mode === "mock" &&
      timerSeconds &&
      secondsLeft <= 0 &&
      !submitted &&
      current &&
      autoTriedRef.current !== index
    ) {
      autoTriedRef.current = index;
      handlerRef.current?.();
    }
  }, [mode, timerSeconds, secondsLeft, submitted, current, index]);

  // NEW: add spoken text to the end of the answer box
  function addVoiceText(text) {
    setUsedVoice(true);
    setAnswer((prev) => {
      const next = prev.trim() ? `${prev.trimEnd()} ${text}` : text;
      return next.slice(0, MAX_LENGTH);
    });
  }

  // Ask the server to evaluate the answer we just saved
  async function runEvaluation(questionId) {
    setEvaluating(true);
    setEvalError("");
    const result = await evaluateAnswer(attemptId, questionId);
    setEvaluating(false);
    if (result?.error) {
      setEvalError(result.error);
      return;
    }
    setFeedback(result.result);
  }

  async function handleSubmit(textOverride) {
    if (busyRef.current || submitted || !current) return;
    busyRef.current = true;
    setSaving(true);
    setError("");

    const text = typeof textOverride === "string" ? textOverride : answer;
    const timeTaken = Math.floor((Date.now() - startRef.current) / 1000);

    const result = await submitAnswer({
      attemptId,
      questionId: current.questionId,
      answerText: text.trim(),
      answerSource: usedVoice && text.trim() ? "voice" : "text", // NEW
      timeTakenSeconds: timeTaken,
    });

    busyRef.current = false;
    setSaving(false);

    if (result?.error) {
      setError(result.error);
      return;
    }
    setSubmitted(true);

    // Practice Mode shows feedback immediately
    if (mode === "practice") {
      runEvaluation(current.questionId);
    }
  }

  // Keep the ref pointing at the newest version of handleSubmit
  useEffect(() => {
    handlerRef.current = handleSubmit;
  });

  function goNext() {
    setIndex(index + 1);
    setAnswer("");
    setUsedVoice(false); // NEW
    setSubmitted(false);
    setError("");
    setFeedback(null);
    setEvalError("");
    setSecondsLeft(timerSeconds);
    startRef.current = Date.now();
  }

  async function handleFinish() {
    setSaving(true);
    setError("");
    const result = await completeInterview(attemptId);
    setSaving(false);
    if (result?.error) {
      setError(result.error);
      return;
    }
    setFinished(true);
    router.refresh(); // reloads the page, which now shows the evaluation screen
  }

  // ---------- Screens ----------

  if (finished) {
    return (
      <div className="mx-auto max-w-2xl px-4 py-16 text-center">
        <h1 className="text-3xl font-bold">Interview complete 🎉</h1>
        <p className="mt-4 text-slate-600">Preparing your results...</p>
      </div>
    );
  }

  if (!current) {
    return (
      <div className="mx-auto max-w-2xl px-4 py-16 text-center">
        <h1 className="text-3xl font-bold">All questions answered</h1>
        <p className="mt-4 text-slate-600">
          Finish the interview to save your attempt.
        </p>
        {error && <p className="mt-4 text-sm text-red-600">{error}</p>}
        <button
          onClick={handleFinish}
          disabled={saving}
          className="mt-8 rounded-lg bg-indigo-600 px-6 py-3 font-semibold text-white hover:bg-indigo-700 disabled:opacity-60"
        >
          {saving ? "Finishing..." : "Finish Interview"}
        </button>
      </div>
    );
  }

  const roundItems = items.filter((item) => item.round === current.round);
  const positionInRound =
    roundItems.findIndex((item) => item.questionId === current.questionId) + 1;
  const isLast = index === items.length - 1;
  const progress = (index / items.length) * 100;
  const overTime = timerSeconds && secondsLeft <= 0;

  return (
    <div className="mx-auto max-w-3xl px-4 py-10">
      {/* Header */}
      <div className="flex flex-wrap items-center justify-between gap-2 text-sm">
        <p className="font-semibold text-indigo-600">
          {languageName} · Round {current.round} of 3:{" "}
          {ROUND_NAMES[current.round]}
        </p>
        <p className="text-slate-500">
          {mode === "mock" ? "Mock Interview" : "Practice Mode"}
        </p>
      </div>

      {/* Progress bar */}
      <div className="mt-3 h-2 w-full rounded-full bg-slate-200">
        <div
          className="h-2 rounded-full bg-indigo-500 transition-all"
          style={{ width: `${progress}%` }}
        />
      </div>
      <p className="mt-2 text-xs text-slate-500">
        Question {positionInRound} of {roundItems.length} in this round ·{" "}
        {index + 1} of {items.length} overall
      </p>

      {/* Question card */}
      <div className="mt-6 rounded-xl border border-slate-200 bg-white p-6 shadow-sm">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <p className="text-xs uppercase tracking-wide text-slate-500">
            {current.topic} · {current.difficulty}
          </p>

          {timerSeconds && !submitted && (
            <p
              className={`text-sm font-semibold ${
                overTime || secondsLeft <= 30 ? "text-red-600" : "text-slate-700"
              }`}
            >
              {overTime
                ? mode === "mock"
                  ? "Time is up"
                  : `Over time by ${formatTime(secondsLeft)}. Keep going, no penalty.`
                : `⏱ ${formatTime(secondsLeft)} left`}
            </p>
          )}
        </div>

        <h2 className="mt-3 text-xl font-semibold leading-snug">{current.text}</h2>

        {/* NEW: microphone (key makes it reset on every question) */}
        <VoiceInput
          key={index}
          onFinalText={addVoiceText}
          disabled={submitted || saving}
        />

        <textarea
          value={answer}
          onChange={(e) => setAnswer(e.target.value)}
          disabled={submitted || saving}
          maxLength={MAX_LENGTH}
          rows={9}
          placeholder="Type your answer here, or use the microphone above. Explain in your own words."
          className="mt-4 w-full rounded-lg border border-slate-300 p-3 outline-none focus:border-indigo-500 focus:ring-1 focus:ring-indigo-500 disabled:bg-slate-50"
        />
        <p className="mt-1 text-right text-xs text-slate-400">
          {answer.length} / {MAX_LENGTH}
        </p>

        {error && <p className="mt-2 text-sm text-red-600">{error}</p>}

        {!submitted ? (
          <div className="mt-4 flex flex-wrap gap-3">
            <button
              onClick={() => handleSubmit()}
              disabled={saving || answer.trim().length === 0}
              className="rounded-lg bg-indigo-600 px-6 py-2 font-semibold text-white hover:bg-indigo-700 disabled:opacity-50"
            >
              {saving ? "Saving..." : "Submit Answer"}
            </button>
            <button
              onClick={() => handleSubmit("")}
              disabled={saving}
              className="rounded-lg border border-slate-300 px-6 py-2 font-medium text-slate-600 hover:bg-slate-50 disabled:opacity-50"
            >
              Skip
            </button>
          </div>
        ) : (
          <div className="mt-4">
            {mode === "practice" ? (
              <>
                {evaluating && (
                  <div className="rounded-lg bg-indigo-50 p-4 text-sm text-indigo-700">
                    Evaluating your answer...
                  </div>
                )}
                {evalError && (
                  <div className="rounded-lg bg-red-50 p-4 text-sm text-red-700">
                    <p>{evalError}</p>
                    <button
                      onClick={() => runEvaluation(current.questionId)}
                      className="mt-2 font-semibold underline"
                    >
                      Try again
                    </button>
                  </div>
                )}
                {feedback && <FeedbackCard result={feedback} />}
              </>
            ) : (
              <div className="rounded-lg bg-slate-50 p-4 text-sm text-slate-600">
                Answer saved.
              </div>
            )}

            <button
              onClick={isLast ? handleFinish : goNext}
              disabled={saving || evaluating}
              className="mt-4 rounded-lg bg-indigo-600 px-6 py-2 font-semibold text-white hover:bg-indigo-700 disabled:opacity-60"
            >
              {isLast ? "Finish Interview" : "Next Question →"}
            </button>
          </div>
        )}
      </div>
    </div>
  );
}