import Link from "next/link";
import DeleteAttemptButton from "@/components/DeleteAttemptButton";

function formatDate(value) {
  return new Date(value).toLocaleDateString("en-GB", {
    day: "numeric",
    month: "short",
    year: "numeric",
    timeZone: "UTC",
  });
}

function typeLabel(a) {
  if (a.kind === "weak_area") return "Weak-area practice";
  return a.mode === "mock" ? "Mock Interview" : "Practice";
}

export default function RecentAttempts({ attempts }) {
  if (attempts.length === 0) {
    return (
      <p className="mt-4 rounded-xl border border-dashed border-slate-300 bg-white p-6 text-center text-sm text-slate-500">
        No interviews yet. Pick a language above to start your first one.
      </p>
    );
  }

  return (
    <ul className="mt-4 divide-y divide-slate-200 rounded-xl border border-slate-200 bg-white">
      {attempts.map((a) => {
        const inProgress = a.status === "in_progress";
        const fullyEvaluated = a.total > 0 && a.evaluated >= a.total;

        let detail;
        let action;
        if (inProgress) {
          detail = `${a.answered} of ${a.total} answered`;
          action = "Continue →";
        } else if (fullyEvaluated) {
          detail = `Average score ${a.average.toFixed(1)}/10`;
          action = "View results →";
        } else {
          detail = `Evaluation ${a.evaluated} of ${a.total} done`;
          action = "Finish evaluation →";
        }

        return (
          <li key={a.id} className="flex items-center hover:bg-slate-50">
            <Link
              href={
                !inProgress && fullyEvaluated
                  ? `/report/${a.id}`
                  : `/interview/attempt/${a.id}`
              }
              className="flex flex-1 flex-wrap items-center justify-between gap-2 px-5 py-4"
            >
              <div>
                <p className="font-semibold">
                  {a.language}{" "}
                  <span className="text-sm font-normal text-slate-500">
                    · {typeLabel(a)}
                  </span>
                </p>
                <p className="text-sm text-slate-500">
                  {formatDate(a.date)} · {detail}
                </p>
              </div>
              <span className="text-sm font-semibold text-indigo-600">
                {action}
              </span>
            </Link>
            <DeleteAttemptButton id={a.id} />
          </li>
        );
      })}
    </ul>
  );
}