import { Suspense } from "react";
import { redirect } from "next/navigation";
import { connection } from "next/server";
import { createClient } from "@/lib/supabase/server";
import SettingsForms from "@/components/SettingsForms";

async function SettingsContent() {
  await connection();
  const supabase = await createClient();

  const { data } = await supabase.auth.getClaims();
  const claims = data?.claims;
  if (!claims) redirect("/login");

  const { data: profile } = await supabase
    .from("profiles")
    .select("full_name, role")
    .eq("id", claims.sub)
    .maybeSingle();

  return (
    <div className="mx-auto max-w-2xl px-4 py-12">
      <h1 className="text-3xl font-bold">Account settings</h1>
      <div className="mt-8">
        <SettingsForms
          fullName={profile?.full_name ?? ""}
          email={claims.email}
          isAdmin={profile?.role === "admin"}
        />
      </div>
    </div>
  );
}

export default function SettingsPage() {
  return (
    <Suspense
      fallback={<p className="px-4 py-12 text-center text-slate-500">Loading...</p>}
    >
      <SettingsContent />
    </Suspense>
  );
}