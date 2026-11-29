-- ============ QUESTIONS ============
create table public.questions (
  id uuid primary key default gen_random_uuid(),
  language_id uuid not null references public.languages (id) on delete cascade,
  round smallint not null check (round between 1 and 3),
  topic text not null,
  difficulty text not null check (difficulty in ('easy', 'medium', 'hard')),
  question_text text not null,
  expected_concepts text[] not null default '{}',
  evaluation_criteria text,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create index questions_language_round_idx on public.questions (language_id, round);
create index questions_topic_idx on public.questions (topic);

alter table public.questions enable row level security;

create policy "Logged-in users can view active questions"
  on public.questions for select
  to authenticated
  using (is_active = true);

-- Users may read only these columns. The answer key stays hidden.
revoke all on public.questions from anon, authenticated;
grant select (id, language_id, round, topic, difficulty, question_text, is_active)
  on public.questions to authenticated;

-- ============ INTERVIEW ATTEMPTS ============
create table public.interview_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  language_id uuid not null references public.languages (id),
  mode text not null check (mode in ('practice', 'mock')),
  status text not null default 'in_progress'
    check (status in ('in_progress', 'completed')),
  timer_seconds integer check (timer_seconds is null or timer_seconds > 0),
  started_at timestamptz not null default now(),
  completed_at timestamptz
);

create index interview_attempts_user_idx
  on public.interview_attempts (user_id, started_at desc);

alter table public.interview_attempts enable row level security;

create policy "Users can view own attempts"
  on public.interview_attempts for select
  to authenticated
  using ((select auth.uid()) = user_id);

revoke all on public.interview_attempts from anon, authenticated;
grant select on public.interview_attempts to authenticated;

-- ============ USER ANSWERS ============
create table public.user_answers (
  id uuid primary key default gen_random_uuid(),
  attempt_id uuid not null references public.interview_attempts (id) on delete cascade,
  question_id uuid not null references public.questions (id),
  question_order smallint not null check (question_order > 0),
  answer_text text,
  answer_source text check (answer_source in ('text', 'voice')),
  time_taken_seconds integer,
  submitted_at timestamptz,
  unique (attempt_id, question_id),
  unique (attempt_id, question_order)
);

create index user_answers_attempt_idx on public.user_answers (attempt_id);

alter table public.user_answers enable row level security;

create policy "Users can view own answers"
  on public.user_answers for select
  to authenticated
  using (
    exists (
      select 1 from public.interview_attempts a
      where a.id = attempt_id
        and a.user_id = (select auth.uid())
    )
  );

revoke all on public.user_answers from anon, authenticated;
grant select on public.user_answers to authenticated;