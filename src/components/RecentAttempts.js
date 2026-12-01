import Link from "next/link";

const TOTAL_QUESTIONS = 45;

function formatDate(value) {
  return new Date(value).toLocaleDateString("en-GB", {
    day: "numeric",
    month: "short",
    year: "numeric",
    timeZone: "UTC",
  });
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
        const fullyEvaluated = a.evaluated >= TOTAL_QUESTIONS;

        let detail;
        let action;
        if (inProgress) {
          detail = `${a.answered} of ${TOTAL_QUESTIONS} answered`;
          action = "Continue →";
        } else if (fullyEvaluated) {
          detail = `Average score ${a.average.toFixed(1)}/10`;
          action = "View results →";
        } else {
          detail = `Evaluation ${a.evaluated} of ${TOTAL_QUESTIONS} done`;
          action = "Finish evaluation →";
        }

        return (
          <li key={a.id}>
            <Link
                href={
                !inProgress && fullyEvaluated
                  ? `/report/${a.id}`
                  : `/interview/attempt/${a.id}`
              }
              className="flex flex-wrap items-center justify-between gap-2 px-5 py-4 hover:bg-slate-50"
            >
              <div>
                <p className="font-semibold">
                  {a.language}{" "}
                  <span className="text-sm font-normal text-slate-500">
                    · {a.mode === "mock" ? "Mock Interview" : "Practice"}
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
          </li>
        );
      })}
    </ul>
  );
}