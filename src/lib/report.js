// Topics below this percentage are "weak"; at or above STRONG_FROM are "strong"
export const WEAK_BELOW = 60;
export const STRONG_FROM = 75;

// rows: [{ round, topic, score, correctness, understanding, explanation }]
// (every score is out of 10)
export function buildReport(rows) {
  const total = rows.length;
  const sum = (list, pick) => list.reduce((acc, r) => acc + pick(r), 0);

  // Each question is worth 1 point: points = score / 10
  const rounds = [1, 2, 3].map((round) => {
    const list = rows.filter((r) => r.round === round);
    const points = sum(list, (r) => r.score) / 10;
    return {
      round,
      points,
      possible: list.length,
      percentage: list.length > 0 ? (points / list.length) * 100 : 0,
    };
  });

  const totalPoints = sum(rows, (r) => r.score) / 10;
  const percentage = total > 0 ? (totalPoints / total) * 100 : 0;

  const technicalKnowledge =
    total > 0
      ? (sum(rows, (r) => (r.correctness + r.understanding) / 2) / total) * 10
      : 0;
  const answerQuality =
    total > 0 ? (sum(rows, (r) => r.explanation) / total) * 10 : 0;

  // Average score per topic
  const byTopic = new Map();
  for (const r of rows) {
    const t = byTopic.get(r.topic) ?? { topic: r.topic, sum: 0, count: 0 };
    t.sum += r.score;
    t.count += 1;
    byTopic.set(r.topic, t);
  }

  const topics = [...byTopic.values()]
    .map((t) => ({
      topic: t.topic,
      percentage: (t.sum / t.count) * 10,
      count: t.count,
    }))
    .sort((a, b) => a.percentage - b.percentage); // weakest first

  return {
    totalPoints,
    totalPossible: total,
    percentage,
    rounds,
    technicalKnowledge,
    answerQuality,
    topics,
    weak: topics.filter((t) => t.percentage < WEAK_BELOW),
    strong: topics.filter((t) => t.percentage >= STRONG_FROM).reverse(),
  };
}