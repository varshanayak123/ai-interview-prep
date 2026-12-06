import Link from "next/link";
import PageShell from "@/components/PageShell";

export const metadata = { title: "Confirmation problem | AI Interview Prep" };

export default function AuthErrorPage() {
  return (
    <PageShell title="Confirmation link problem">
      <p>
        This confirmation link is invalid or has expired. Try logging in, or
        sign up again to get a new link.
      </p>
      <p>
        <Link href="/login" className="font-semibold text-indigo-600 hover:underline">
          Go to login
        </Link>
      </p>
    </PageShell>
  );
}