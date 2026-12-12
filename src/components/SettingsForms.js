"use client";

import { useActionState } from "react";
import { updateName, deleteAccount } from "@/app/settings/actions";

const inputClass =
  "mt-1 w-full rounded-lg border border-slate-300 bg-white px-3 py-2 text-sm outline-none focus:border-indigo-500";

export default function SettingsForms({ fullName, email, isAdmin }) {
  const [nameState, nameAction, savingName] = useActionState(updateName, {
    ok: false,
    error: null,
  });
  const [deleteState, deleteAction, deleting] = useActionState(deleteAccount, {
    error: null,
  });

  return (
    <div className="space-y-8">
      {/* Profile */}
      <form
        action={nameAction}
        className="rounded-xl border border-slate-200 bg-white p-6"
      >
        <h2 className="text-lg font-semibold">Your profile</h2>

        <p className="mt-3 text-sm text-slate-600">
          Email: <span className="font-medium text-slate-900">{email}</span>
        </p>

        <label className="mt-4 block text-sm font-medium">
          Display name
          <input
            name="full_name"
            required
            maxLength={80}
            defaultValue={fullName ?? ""}
            className={inputClass}
          />
        </label>

        {nameState?.error && (
          <p className="mt-3 text-sm text-red-600">{nameState.error}</p>
        )}
        {nameState?.ok && <p className="mt-3 text-sm text-green-600">Saved.</p>}

        <button
          type="submit"
          disabled={savingName}
          className="mt-4 rounded-lg bg-indigo-600 px-5 py-2 text-sm font-semibold text-white hover:bg-indigo-700 disabled:opacity-60"
        >
          {savingName ? "Saving..." : "Save name"}
        </button>
      </form>

      {/* Danger zone */}
      <form
        action={deleteAction}
        className="rounded-xl border border-red-200 bg-white p-6"
      >
        <h2 className="text-lg font-semibold text-red-700">Delete my account</h2>
        <p className="mt-2 text-sm text-slate-600">
          This permanently deletes your account and all of your interview
          attempts, answers, scores and reports. It cannot be undone.
        </p>

        {isAdmin ? (
          <p className="mt-4 rounded-lg bg-amber-50 p-3 text-sm text-amber-800">
            Admin accounts cannot be deleted from this page.
          </p>
        ) : (
          <>
            <label className="mt-4 block text-sm font-medium">
              Type DELETE to confirm
              <input
                name="confirm"
                autoComplete="off"
                className={inputClass}
              />
            </label>

            {deleteState?.error && (
              <p className="mt-3 text-sm text-red-600">{deleteState.error}</p>
            )}

            <button
              type="submit"
              disabled={deleting}
              className="mt-4 rounded-lg bg-red-600 px-5 py-2 text-sm font-semibold text-white hover:bg-red-700 disabled:opacity-60"
            >
              {deleting ? "Deleting..." : "Delete my account"}
            </button>
          </>
        )}
      </form>
    </div>
  );
}