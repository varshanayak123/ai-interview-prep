create table public.evaluation_results (
  id uuid primary key default gen_random_uuid(),
  user_answer_id uuid not null unique
    references public.user_answers (id) on delete cascade,
  attempt_id uuid not null
    references public.interview_attempts (id) on delete cascade,
  score smallint not null check (score between 0 and 10),
  correctness_score smallint not null check (correctness_score between 0 and 10),
  understanding_score smallint not null check (understanding_score between 0 and 10),
  explanation_score smallint not null check (explanation_score between 0 and 10),
  correct_points text[] not null default '{}',
  missing_concepts text[] not null default '{}',
  incorrect_info text[] not null default '{}',
  suggestions text[] not null default '{}',
  improved_answer text,
  model text,
  created_at timestamptz not null default now()
);

create index evaluation_results_attempt_idx
  on public.evaluation_results (attempt_id);

alter table public.evaluation_results enable row level security;

create policy "Users can view own evaluations"
  on public.evaluation_results for select
  to authenticated
  using (
    exists (
      select 1 from public.interview_attempts a
      where a.id = attempt_id
        and a.user_id = (select auth.uid())
    )
  );

revoke all on public.evaluation_results from anon, authenticated;
grant select on public.evaluation_results to authenticated;