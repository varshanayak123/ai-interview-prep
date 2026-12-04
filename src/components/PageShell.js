export default function PageShell({ title, children }) {
  return (
    <div className="mx-auto max-w-3xl px-4 py-16">
      <h1 className="text-4xl font-bold">{title}</h1>
      <div className="mt-8 space-y-6 leading-relaxed text-slate-600">
        {children}
      </div>
    </div>
  );
}