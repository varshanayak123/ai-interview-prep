"use client";

import { useActionState } from "react";
import { deleteQuestion } from "@/app/admin/actions";

export default function DeleteQuestionButton({ id }) {
  const [state, action, pending] = useActionState(deleteQuestion, {
    error: null,
  });

  return (
    <form
      action={action}
      onSubmit={(e) => {
        if (!window.confirm("Delete this question permanently?")) {
          e.preventDefault();
        }
      }}
    >
      <input type="hidden" name="id" value={id} />
      <button
        type="submit"
        disabled={pending}
        className="text-sm font-semibold text-red-600 hover:underline disabled:opacity-60"
      >
        {pending ? "Deleting..." : "Delete"}
      </button>
      {state?.error && (
        <p className="mt-1 max-w-xs text-xs text-red-600">{state.error}</p>
      )}
    </form>
  );
}