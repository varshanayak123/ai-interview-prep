// lib/performance.js
// Pure calculation helpers for the My Performance page. No database calls here.

// NEW: weak-area practice sessions are short and hard on purpose, so they are
// kept out of the overall stats. Attempts without a "kind" count as full.
export function isFullAttempt(attempt) {
  return attempt.kind !== "weak_area";
}

export function computePerformance(attempts, evaluations, languages) {
  // 1) Average evaluation score for each attempt
  const perAttempt = {};
  for (const ev of evaluations) {
    if (ev.score === null || ev.score === undefined) continue;
    if (!perAttempt[ev.attempt_id]) perAttempt[ev.attempt_id] = { sum: 0, count: 0 };
    perAttempt[ev.attempt_id].sum += ev.score;
    perAttempt[ev.attempt_id].count += 1;
  }

  const languageName = {};
  for (const lang of languages) languageName[lang.id] = lang.name;

  const enriched = attempts.map((a) => {
    const s = perAttempt[a.id];
    return {
      ...a,
      languageName: languageName[a.language_id] || "Unknown",
      avgScore: s ? s.sum / s.count : null,
      answersEvaluated: s ? s.count : 0,
    };
  });

  // CHANGED: stats use full interviews only, and only the finished ones are scored
  const full = enriched.filter(isFullAttempt);
  const scored = full.filter((a) => a.avgScore !== null && a.completed_at);

  // 2) Summary cards
  const summary = {
    totalAttempts: full.length,
    completedAttempts: full.filter((a) => a.completed_at).length,
    averageScore: scored.length
      ? scored.reduce((t, a) => t + a.avgScore, 0) / scored.length
      : null,
    bestScore: scored.length ? Math.max(...scored.map((a) => a.avgScore)) : null,
  };

  // 3) Per-language breakdown (CHANGED: built from `full`, scores from finished attempts)
  const byLang = {};
  for (const a of full) {
    if (!byLang[a.language_id]) {
      byLang[a.language_id] = { name: a.languageName, attempts: 0, scoredSum: 0, scoredCount: 0 };
    }
    byLang[a.language_id].attempts += 1;
    if (a.avgScore !== null && a.completed_at) {
      byLang[a.language_id].scoredSum += a.avgScore;
      byLang[a.language_id].scoredCount += 1;
    }
  }
  const perLanguage = Object.values(byLang)
    .map((l) => ({
      name: l.name,
      attempts: l.attempts,
      avgScore: l.scoredCount ? l.scoredSum / l.scoredCount : null,
    }))
    .sort((x, y) => x.name.localeCompare(y.name));

  // 4) Recent attempts (newest first). This list still shows every kind of
  //    attempt, so your weak-area sessions stay visible in your history.
  const recent = [...enriched]
    .sort((a, b) => new Date(b.started_at) - new Date(a.started_at))
    .slice(0, 10);

  return { summary, perLanguage, recent };
}

// ---- Phase 9B: breakdown by round and by topic ----

export const ROUND_NAMES = {
  1: "Fundamentals",
  2: "Intermediate",
  3: "Advanced / Job",
};

// CHANGED: optional 4th argument. Pass the same `attempts` you give
// computePerformance so weak-area sessions are left out of the breakdown.
export function computeBreakdown(evaluations, answers, questions, attempts = null) {
  const allowed = attempts
    ? new Set(attempts.filter(isFullAttempt).map((a) => a.id))
    : null;

  const answerToQuestion = {};
  for (const a of answers) answerToQuestion[a.id] = a.question_id;

  const questionInfo = {};
  for (const q of questions) questionInfo[q.id] = q;

  const rounds = {};
  const topics = {};

  for (const ev of evaluations) {
    if (ev.score === null || ev.score === undefined) continue;
    if (allowed && !allowed.has(ev.attempt_id)) continue; // NEW
    const q = questionInfo[answerToQuestion[ev.user_answer_id]];
    if (!q) continue;

    if (!rounds[q.round]) rounds[q.round] = { sum: 0, count: 0 };
    rounds[q.round].sum += ev.score;
    rounds[q.round].count += 1;

    const topic = q.topic || "General";
    if (!topics[topic]) topics[topic] = { sum: 0, count: 0 };
    topics[topic].sum += ev.score;
    topics[topic].count += 1;
  }

  const perRound = Object.entries(rounds)
    .map(([round, r]) => ({
      round: Number(round),
      name: ROUND_NAMES[round] || `Round ${round}`,
      answers: r.count,
      avgScore: r.sum / r.count,
    }))
    .sort((a, b) => a.round - b.round);

  const perTopic = Object.entries(topics)
    .map(([topic, t]) => ({
      topic,
      answers: t.count,
      avgScore: t.sum / t.count,
    }))
    .sort((a, b) => a.avgScore - b.avgScore); // weakest first

  return { perRound, perTopic };
}