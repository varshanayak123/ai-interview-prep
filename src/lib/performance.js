// lib/performance.js
// Pure calculation helpers for the My Performance page. No database calls here.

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

  const scored = enriched.filter((a) => a.avgScore !== null);

  // 2) Summary cards
  const summary = {
    totalAttempts: enriched.length,
    completedAttempts: enriched.filter((a) => a.completed_at).length,
    averageScore: scored.length
      ? scored.reduce((t, a) => t + a.avgScore, 0) / scored.length
      : null,
    bestScore: scored.length ? Math.max(...scored.map((a) => a.avgScore)) : null,
  };

  // 3) Per-language breakdown
  const byLang = {};
  for (const a of enriched) {
    if (!byLang[a.language_id]) {
      byLang[a.language_id] = { name: a.languageName, attempts: 0, scoredSum: 0, scoredCount: 0 };
    }
    byLang[a.language_id].attempts += 1;
    if (a.avgScore !== null) {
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

  // 4) Recent attempts (newest first)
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

export function computeBreakdown(evaluations, answers, questions) {
  const answerToQuestion = {};
  for (const a of answers) answerToQuestion[a.id] = a.question_id;

  const questionInfo = {};
  for (const q of questions) questionInfo[q.id] = q;

  const rounds = {};
  const topics = {};

  for (const ev of evaluations) {
    if (ev.score === null || ev.score === undefined) continue;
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