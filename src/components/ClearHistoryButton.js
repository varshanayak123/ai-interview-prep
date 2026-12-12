"use client";

import { useActionState } from "react";
import { deleteAllHistory } from "@/app/dashboard/actions";

export default function ClearHistoryButton() {
  const [state, action, pending] = useActionState(deleteAllHistory, {
    error: null,
  });

  return (
    <form
      action={action}
      onSubmit={(e) => {
        if (
          !window.confirm(
            "Delete ALL of your interview history, including older attempts that are not shown here? Your scores, reports and progress will be removed. This cannot be undone."
          )
        ) {
          e.preventDefault();
        }
      }}
    >
      <button
        type="submit"
        disabled={pending}
        className="rounded-lg border border-red-300 px-4 py-2 text-sm font-semibold text-red-600 hover:bg-red-50 disabled:opacity-60"
      >
        {pending ? "Clearing..." : "Clear all history"}
      </button>
      {state?.error && <p className="mt-1 text-xs text-red-600">{state.error}</p>}
    </form>
  );
}