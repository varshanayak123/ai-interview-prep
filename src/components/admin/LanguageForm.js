"use client";

import { useActionState, useEffect, useRef } from "react";
import { saveLanguage, deleteLanguage } from "@/app/admin/actions";

const inputClass =
  "mt-1 w-full rounded-lg border border-slate-300 bg-white px-3 py-2 text-sm outline-none focus:border-indigo-500";

export default function LanguageForm({ language, questionCount = 0 }) {
  const isEdit = Boolean(language);
  const formRef = useRef(null);

  const [state, formAction, saving] = useActionState(saveLanguage, {
    error: null,
    ok: false,
  });
  const [deleteState, deleteAction, deleting] = useActionState(deleteLanguage, {
    error: null,
  });

  // Clear the "add" form after a successful save
  useEffect(() => {
    if (state?.ok && !isEdit) formRef.current?.reset();
  }, [state, isEdit]);

  return (
    <div className="rounded-xl border border-slate-200 bg-white p-5">
      {isEdit && (
        <p className="mb-3 text-xs text-slate-500">
          {questionCount} questions in this language
        </p>
      )}

      <form ref={formRef} action={formAction}>
        {isEdit && <input type="hidden" name="id" value={language.id} />}

        <div className="grid gap-4 sm:grid-cols-2">
          <label className="text-sm font-medium">
            Name
            <input
              name="name"
              required
              maxLength={50}
              defaultValue={language?.name ?? ""}
              className={inputClass}
            />
          </label>

          <label className="text-sm font-medium">
            Slug (used in the URL)
            <input
              name="slug"
              required
              maxLength={30}
              defaultValue={language?.slug ?? ""}
              className={inputClass}
            />
          </label>

          <label className="text-sm font-medium sm:col-span-2">
            Description
            <input
              name="description"
              maxLength={200}
              defaultValue={language?.description ?? ""}
              className={inputClass}
            />
          </label>

          <label className="text-sm font-medium">
            Sort order
            <input
              name="sort_order"
              type="number"
              min={0}
              max={1000}
              defaultValue={language?.sort_order ?? 0}
              className={inputClass}
            />
          </label>

          <label className="flex items-center gap-2 pt-6 text-sm font-medium">
            <input
              name="is_active"
              type="checkbox"
              defaultChecked={language?.is_active ?? true}
              className="h-4 w-4"
            />
            Active (visible to students)
          </label>
        </div>

        {isEdit && (
          <p className="mt-3 text-xs text-slate-500">
            Changing the slug changes the interview page address.
          </p>
        )}

        {state?.error && <p className="mt-3 text-sm text-red-600">{state.error}</p>}
        {state?.ok && isEdit && <p className="mt-3 text-sm text-green-600">Saved.</p>}

        <button
          type="submit"
          disabled={saving}
          className="mt-4 rounded-lg bg-indigo-600 px-5 py-2 text-sm font-semibold text-white hover:bg-indigo-700 disabled:opacity-60"
        >
          {saving ? "Saving..." : isEdit ? "Save changes" : "Add language"}
        </button>
      </form>

      {isEdit && (
        <form
          action={deleteAction}
          onSubmit={(e) => {
            if (
              !window.confirm(
                `Delete ${language.name} and all of its questions? This cannot be undone.`
              )
            ) {
              e.preventDefault();
            }
          }}
          className="mt-3"
        >
          <input type="hidden" name="id" value={language.id} />
          <button
            type="submit"
            disabled={deleting}
            className="text-sm font-semibold text-red-600 hover:underline disabled:opacity-60"
          >
            {deleting ? "Deleting..." : "Delete language"}
          </button>
          {deleteState?.error && (
            <p className="mt-1 text-sm text-red-600">{deleteState.error}</p>
          )}
        </form>
      )}
    </div>
  );
}