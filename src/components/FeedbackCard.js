function scoreColor(score) {
  if (score >= 7) return "text-green-600";
  if (score >= 5) return "text-amber-600";
  return "text-red-600";
}

function List({ title, items, titleClass }) {
  if (!items || items.length === 0) return null;
  return (
    <div className="mt-4">
      <h4 className={`text-sm font-semibold ${titleClass}`}>{title}</h4>
      <ul className="mt-1 list-disc space-y-1 pl-5 text-sm text-slate-700">
        {items.map((item, i) => (
          <li key={i}>{item}</li>
        ))}
      </ul>
    </div>
  );
}

export default function FeedbackCard({ result }) {
  const subScores = [
    ["Correctness", result.correctness_score],
    ["Technical Understanding", result.understanding_score],
    ["Explanation", result.explanation_score],
  ];

  return (
    <div className="rounded-xl border border-slate-200 bg-slate-50 p-5">
      <p className={`text-3xl font-bold ${scoreColor(result.score)}`}>
        Score: {result.score}/10
      </p>

      <div className="mt-3 grid gap-2 sm:grid-cols-3">
        {subScores.map(([label, value]) => (
          <div key={label} className="rounded-lg bg-white p-3 text-center">
            <p className="text-xs text-slate-500">{label}</p>
            <p className={`text-lg font-semibold ${scoreColor(value)}`}>
              {value}/10
            </p>
          </div>
        ))}
      </div>

      <List title="What you did well" items={result.correct_points} titleClass="text-green-700" />
      <List title="What you missed" items={result.missing_concepts} titleClass="text-amber-700" />
      <List title="Incorrect or inaccurate" items={result.incorrect_info} titleClass="text-red-700" />
      <List title="How to improve" items={result.suggestions} titleClass="text-indigo-700" />

      {result.improved_answer && (
        <div className="mt-4">
          <h4 className="text-sm font-semibold text-slate-800">Sample improved answer</h4>
          <p className="mt-1 rounded-lg bg-white p-3 text-sm leading-relaxed text-slate-700">
            {result.improved_answer}
          </p>
        </div>
      )}
    </div>
  );
}