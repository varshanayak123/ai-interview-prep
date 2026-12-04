import PageShell from "@/components/PageShell";

export const metadata = { title: "Contact | AI Interview Prep" };

export default function ContactPage() {
  return (
    <PageShell title="Contact">
      <p>
        Questions, feedback, or a request to delete your account and data? Send
        us an email and we will get back to you.
      </p>
      <p>
        Email:{" "}
        <a
          href="mailto:YOUR-EMAIL@example.com"
          className="font-semibold text-indigo-600 hover:underline"
        >
          YOUR-EMAIL@example.com
        </a>
      </p>
    </PageShell>
  );
}