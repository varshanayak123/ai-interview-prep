"use server";

import { redirect } from "next/navigation";
import { revalidatePath } from "next/cache";
import { getAdmin } from "@/lib/admin";
import { createAdminClient } from "@/lib/supabase/admin";

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const DIFFICULTIES = ["easy", "medium", "hard"];

function field(formData, key) {
  return String(formData.get(key) ?? "").trim();
}

// ================= LANGUAGES =================

export async function saveLanguage(prevState, formData) {
  if (!(await getAdmin())) return { error: "Not allowed." };

  const id = field(formData, "id");
  const name = field(formData, "name");
  const slug = field(formData, "slug").toLowerCase();
  const description = field(formData, "description");
  const sortOrder = Number.parseInt(field(formData, "sort_order") || "0", 10);
  const isActive = formData.get("is_active") === "on";

  if (id && !UUID.test(id)) return { error: "Invalid language." };
  if (name.length < 1 || name.length > 50) {
    return { error: "Name must be 1 to 50 characters." };
  }
  if (!/^[a-z0-9-]{1,30}$/.test(slug)) {
    return {
      error: "Slug may only use lowercase letters, numbers and hyphens (max 30).",
    };
  }
  if (description.length > 200) {
    return { error: "Description is too long (max 200 characters)." };
  }
  if (!Number.isInteger(sortOrder) || sortOrder < 0 || sortOrder > 1000) {
    return { error: "Sort order must be a number from 0 to 1000." };
  }

  const admin = createAdminClient();
  const row = {
    name,
    slug,
    description: description || null,
    sort_order: sortOrder,
    is_active: isActive,
  };

  const { error } = id
    ? await admin.from("languages").update(row).eq("id", id)
    : await admin.from("languages").insert(row);

  if (error) {
    if (error.code === "23505") {
      return { error: "A language with that name or slug already exists." };
    }
    console.error("saveLanguage failed:", error.message);
    return { error: "Could not save the language." };
  }

  revalidatePath("/admin/languages");
  revalidatePath("/admin");
  return { ok: true, error: null };
}

export async function deleteLanguage(prevState, formData) {
  if (!(await getAdmin())) return { error: "Not allowed." };

  const id = field(formData, "id");
  if (!UUID.test(id)) return { error: "Invalid language." };

  const admin = createAdminClient();
  const { error } = await admin.from("languages").delete().eq("id", id);

  if (error) {
    if (error.code === "23503") {
      return {
        error:
          "This language has interview history, so it cannot be deleted. Untick Active to hide it instead.",
      };
    }
    console.error("deleteLanguage failed:", error.message);
    return { error: "Could not delete the language." };
  }

  revalidatePath("/admin/languages");
  revalidatePath("/admin");
  return { error: null };
}

// ================= QUESTIONS =================

export async function saveQuestion(prevState, formData) {
  if (!(await getAdmin())) return { error: "Not allowed." };

  const id = field(formData, "id");
  const languageId = field(formData, "language_id");
  const round = Number.parseInt(field(formData, "round"), 10);
  const difficulty = field(formData, "difficulty");
  const topic = field(formData, "topic");
  const questionText = field(formData, "question_text");
  const criteria = field(formData, "evaluation_criteria");
  const isActive = formData.get("is_active") === "on";
  const concepts = String(formData.get("expected_concepts") ?? "")
    .split("\n")
    .map((line) => line.trim())
    .filter(Boolean);

  if (id && !UUID.test(id)) return { error: "Invalid question." };
  if (!UUID.test(languageId)) return { error: "Please choose a language." };
  if (![1, 2, 3].includes(round)) return { error: "Round must be 1, 2 or 3." };
  if (!DIFFICULTIES.includes(difficulty)) {
    return { error: "Please choose a difficulty." };
  }
  if (topic.length < 1 || topic.length > 80) {
    return { error: "Topic must be 1 to 80 characters." };
  }
  if (questionText.length < 10 || questionText.length > 1000) {
    return { error: "Question text must be 10 to 1000 characters." };
  }
  if (concepts.length < 1 || concepts.length > 10) {
    return { error: "Add 1 to 10 expected concepts, one per line." };
  }
  if (concepts.some((c) => c.length > 200)) {
    return { error: "Each expected concept must be under 200 characters." };
  }
  if (criteria.length > 1000) {
    return { error: "Evaluation criteria is too long (max 1000 characters)." };
  }

  const admin = createAdminClient();

  const { data: language } = await admin
    .from("languages")
    .select("id")
    .eq("id", languageId)
    .maybeSingle();
  if (!language) return { error: "That language does not exist." };

  const row = {
    language_id: languageId,
    round,
    topic,
    difficulty,
    question_text: questionText,
    expected_concepts: concepts,
    evaluation_criteria: criteria || null,
    is_active: isActive,
  };

  const { error } = id
    ? await admin.from("questions").update(row).eq("id", id)
    : await admin.from("questions").insert(row);

  if (error) {
    console.error("saveQuestion failed:", error.message);
    return { error: "Could not save the question." };
  }

  revalidatePath("/admin/questions");
  revalidatePath("/admin");
  // redirect() must be called outside try/catch
  redirect("/admin/questions");
}

export async function deleteQuestion(prevState, formData) {
  if (!(await getAdmin())) return { error: "Not allowed." };

  const id = field(formData, "id");
  if (!UUID.test(id)) return { error: "Invalid question." };

  const admin = createAdminClient();
  const { error } = await admin.from("questions").delete().eq("id", id);

  if (error) {
    if (error.code === "23503") {
      return {
        error:
          "This question was used in interviews, so it cannot be deleted. Edit it and untick Active to hide it instead.",
      };
    }
    console.error("deleteQuestion failed:", error.message);
    return { error: "Could not delete the question." };
  }

  revalidatePath("/admin/questions");
  revalidatePath("/admin");
  return { error: null };
}