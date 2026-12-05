-- Mark what kind of attempt this is
alter table public.interview_attempts
  add column if not exists kind text not null default 'full'
  check (kind in ('full', 'weak_area'));

create or replace function public.start_weak_area_practice(
  p_language_slug text,
  p_timer_seconds integer default null
)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_user_id uuid := auth.uid();
  v_language_id uuid;
  v_attempt_id uuid;
  v_inserted integer;
begin
  if v_user_id is null then
    raise exception 'You must be logged in.';
  end if;

  if p_timer_seconds is not null
     and (p_timer_seconds < 30 or p_timer_seconds > 1800) then
    raise exception 'Invalid timer value.';
  end if;

  select id into v_language_id
  from public.languages
  where slug = p_language_slug and is_active = true;

  if v_language_id is null then
    raise exception 'Language not found.';
  end if;

  insert into public.interview_attempts
    (user_id, language_id, mode, kind, timer_seconds)
  values
    (v_user_id, v_language_id, 'practice', 'weak_area', p_timer_seconds)
  returning id into v_attempt_id;

  -- Average score per topic for this user in this language,
  -- then the 10 questions from the lowest-scoring topics
  with topic_scores as (
    select q.topic, avg(er.score) as avg_score
    from public.evaluation_results er
    join public.interview_attempts ia on ia.id = er.attempt_id
    join public.user_answers ua on ua.id = er.user_answer_id
    join public.questions q on q.id = ua.question_id
    where ia.user_id = v_user_id
      and ia.language_id = v_language_id
    group by q.topic
  ),
  picked as (
    select q.id, q.round
    from public.questions q
    join topic_scores ts on ts.topic = q.topic
    where q.language_id = v_language_id
      and q.is_active = true
    order by ts.avg_score asc, random()
    limit 10
  )
  insert into public.user_answers (attempt_id, question_id, question_order)
  select v_attempt_id, p.id,
         (row_number() over (order by p.round, random()))::smallint
  from picked p;

  get diagnostics v_inserted = row_count;

  -- Nothing to practise yet: this also undoes the attempt row above
  if v_inserted = 0 then
    raise exception 'Complete an interview in this language first so we can find your weak areas.';
  end if;

  return v_attempt_id;
end;
$$;

revoke all on function public.start_weak_area_practice(text, integer) from public, anon;
grant execute on function public.start_weak_area_practice(text, integer) to authenticated;