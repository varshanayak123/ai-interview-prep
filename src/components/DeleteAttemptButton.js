"use client";

import { useActionState } from "react";
import { deleteAttempt } from "@/app/dashboard/actions";

export default function DeleteAttemptButton({ id }) {
  const [state, action, pending] = useActionState(deleteAttempt, {
    error: null,
  });

  return (
    <form
      action={action}
      onSubmit={(e) => {
        if (
          !window.confirm(
            "Delete this attempt with all its answers, scores and report? This cannot be undone."
          )
        ) {
          e.preventDefault();
        }
      }}
      className="px-4"
    >
      <input type="hidden" name="id" value={id} />
      <button
        type="submit"
        disabled={pending}
        className="text-sm font-semibold text-red-600 hover:underline disabled:opacity-60"
      >
        {pending ? "Deleting..." : "Delete"}
      </button>
      {state?.error && <p className="mt-1 text-xs text-red-600">{state.error}</p>}
    </form>
  );
}