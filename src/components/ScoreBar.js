function barColor(percentage) {
  if (percentage >= 75) return "bg-green-500";
  if (percentage >= 60) return "bg-amber-500";
  return "bg-red-500";
}

export default function ScoreBar({ label, value, detail }) {
  const width = Math.max(0, Math.min(100, value));

  return (
    <div>
      <div className="flex items-baseline justify-between gap-3 text-sm">
        <span className="font-medium text-slate-700">{label}</span>
        <span className="text-slate-600">{detail ?? `${Math.round(value)}%`}</span>
      </div>
      <div className="mt-1 h-2 w-full rounded-full bg-slate-200">
        <div
          className={`h-2 rounded-full ${barColor(value)}`}
          style={{ width: `${width}%` }}
        />
      </div>
    </div>
  );
}