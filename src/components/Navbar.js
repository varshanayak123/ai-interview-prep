"use client";

import Link from "next/link";
import { useEffect, useState } from "react";
import { useRouter } from "next/navigation";
import { createClient } from "@/lib/supabase/client";

export default function Navbar() {
  const router = useRouter();
  const [menuOpen, setMenuOpen] = useState(false);
  const [user, setUser] = useState(null);
  const [isAdmin, setIsAdmin] = useState(false);

  useEffect(() => {
    const supabase = createClient();

    // Display only: the real admin check happens on the server
    async function loadRole(currentUser) {
      if (!currentUser) {
        setIsAdmin(false);
        return;
      }
      const { data } = await supabase
        .from("profiles")
        .select("role")
        .eq("id", currentUser.id)
        .maybeSingle();
      setIsAdmin(data?.role === "admin");
    }

    supabase.auth.getUser().then(({ data }) => {
      setUser(data.user);
      loadRole(data.user);
    });

    const {
      data: { subscription },
    } = supabase.auth.onAuthStateChange((_event, session) => {
      const nextUser = session?.user ?? null;
      setUser(nextUser);
      // Run the query outside the callback to avoid auth deadlocks
      setTimeout(() => loadRole(nextUser), 0);
    });

    return () => subscription.unsubscribe();
  }, []);

  async function handleLogout() {
    const supabase = createClient();
    await supabase.auth.signOut();
    setMenuOpen(false);
    router.push("/");
    router.refresh();
  }

  const linkClass = "text-sm font-medium text-slate-600 hover:text-indigo-600";
  const primaryBtn =
    "rounded-lg bg-indigo-600 px-4 py-2 text-sm font-semibold text-white hover:bg-indigo-700";
  const mobileLink = "rounded-md px-3 py-2 hover:bg-slate-100";

  return (
    <header className="sticky top-0 z-50 border-b border-slate-200 bg-white/90 backdrop-blur">
      <nav className="mx-auto flex max-w-6xl items-center justify-between px-4 py-3">
        <Link href="/" className="text-xl font-bold text-indigo-600">
          AI Interview Prep
        </Link>

        {/* Desktop menu */}
        <div className="hidden items-center gap-6 md:flex">
          <Link href="/" className={linkClass}>Home</Link>
          <Link href="/about" className={linkClass}>About</Link>
          {user ? (
            <>
              <Link href="/dashboard" className={linkClass}>Dashboard</Link>
              <Link href="/my-performance" className={linkClass}>My Performance</Link>
              <Link href="/settings" className={linkClass}>Settings</Link>
              {isAdmin && (
                <Link href="/admin" className={linkClass}>Admin</Link>
              )}
              <button onClick={handleLogout} className={primaryBtn}>
                Logout
              </button>
            </>
          ) : (
            <>
              <Link href="/login" className={linkClass}>Login</Link>
              <Link href="/signup" className={primaryBtn}>Sign Up</Link>
            </>
          )}
        </div>

        {/* Mobile menu button */}
        <button
          className="rounded-md p-2 text-2xl text-slate-700 md:hidden"
          onClick={() => setMenuOpen(!menuOpen)}
          aria-label="Toggle menu"
        >
          {menuOpen ? "✕" : "☰"}
        </button>
      </nav>

      {/* Mobile dropdown */}
      {menuOpen && (
        <div
          className="flex flex-col gap-1 border-t border-slate-200 bg-white px-4 py-3 md:hidden"
          onClick={() => setMenuOpen(false)}
        >
          <Link href="/" className={mobileLink}>Home</Link>
          <Link href="/about" className={mobileLink}>About</Link>
          {user ? (
            <>
              <Link href="/dashboard" className={mobileLink}>Dashboard</Link>
              <Link href="/my-performance" className={mobileLink}>My Performance</Link>
              <Link href="/settings" className={mobileLink}>Settings</Link>
              {isAdmin && (
                <Link href="/admin" className={mobileLink}>Admin</Link>
              )}
              <button
                onClick={handleLogout}
                className="mt-2 rounded-lg bg-indigo-600 px-3 py-2 font-semibold text-white"
              >
                Logout
              </button>
            </>
          ) : (
            <>
              <Link href="/login" className={mobileLink}>Login</Link>
              <Link
                href="/signup"
                className="mt-2 rounded-lg bg-indigo-600 px-3 py-2 text-center font-semibold text-white"
              >
                Sign Up
              </Link>
            </>
          )}
        </div>
      )}
    </header>
  );
}