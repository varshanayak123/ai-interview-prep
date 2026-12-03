// components/ScoreTrend.js
// Simple bar graph of average score per attempt, oldest on the left. No libraries.

export default function ScoreTrend({ attempts, scoreMax }) {
  // attempts arrive newest first, so reverse them; keep only scored attempts
  const points = [...attempts].reverse().filter((a) => a.avgScore !== null);

  if (points.length === 0) {
    return (
      <p className="rounded-xl border border-dashed border-gray-300 p-6 text-center text-sm text-gray-500">
        Finish an interview with evaluated answers to see your score trend.
      </p>
    );
  }

  return (
    <div className="rounded-xl border border-gray-200 bg-white p-5">
      <div className="flex h-48 items-end gap-3">
        {points.map((a) => {
          const pct = Math.max(4, Math.min(100, (a.avgScore / scoreMax) * 100));
          return (
            <div key={a.id} className="flex h-full flex-1 flex-col items-center justify-end">
              <span className="mb-1 text-xs font-medium text-gray-700">
                {a.avgScore.toFixed(1)}
              </span>
              <div
                className="w-full max-w-12 rounded-t-md bg-indigo-500"
                style={{ height: `${pct}%` }}
                title={`${a.languageName} (${a.mode})`}
              />
            </div>
          );
        })}
      </div>
      <div className="mt-2 flex gap-3">
        {points.map((a) => (
          <div key={a.id} className="flex-1 text-center text-[11px] leading-tight text-gray-500">
            {a.languageName}
          </div>
        ))}
      </div>
      <p className="mt-3 text-xs text-gray-400">
        Average score per attempt (out of {scoreMax}), oldest to newest, last 10 attempts.
      </p>
    </div>
  );
}