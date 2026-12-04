import PageShell from "@/components/PageShell";

export const metadata = { title: "Privacy Policy | AI Interview Prep" };

const sections = [
  {
    title: "What we collect",
    text: "Your name and email address when you sign up, plus the answers you submit (typed or spoken text), your scores, the AI feedback, and your interview history.",
  },
  {
    title: "How we use it",
    text: "We use your data to run interviews, show your results and track your progress. We do not sell your data and we do not show ads.",
  },
  {
    title: "AI evaluation",
    text: "To score your answers, the text of your answer and the related question are sent to Google Gemini. Please do not include passwords or other personal secrets in your answers. Google handles that data under its own terms.",
  },
  {
    title: "Voice answers",
    text: "If you use the microphone, speech recognition is done by your browser speech service. In some browsers, such as Chrome, the audio is processed by an online service. We only receive the resulting text and we do not store audio.",
  },
  {
    title: "Storage and security",
    text: "Your data is stored with our database provider, Supabase. Each account can only access its own interviews and results. Logging in uses secure cookies.",
  },
  {
    title: "Your choices",
    text: "You can ask us to delete your account and all of your data at any time using the Contact page.",
  },
];

export default function PrivacyPage() {
  return (
    <PageShell title="Privacy Policy">
      <p>Last updated: December 2026</p>
      {sections.map((s) => (
        <section key={s.title}>
          <h2 className="text-xl font-semibold text-slate-900">{s.title}</h2>
          <p className="mt-2">{s.text}</p>
        </section>
      ))}
    </PageShell>
  );
}