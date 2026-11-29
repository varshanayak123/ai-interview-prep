import Link from "next/link";

export default function LanguageCard({ language }) {
  return (
    <Link
      href={`/interview/${language.slug}`}
      className="block rounded-xl border border-slate-200 bg-white p-6 shadow-sm transition hover:border-indigo-400 hover:shadow-md"
    >
      <h3 className="text-xl font-semibold text-indigo-600">{language.name}</h3>
      <p className="mt-2 text-sm text-slate-600">{language.description}</p>
      <p className="mt-4 text-sm font-semibold text-indigo-600">
        Start interview →
      </p>
    </Link>
  );
}