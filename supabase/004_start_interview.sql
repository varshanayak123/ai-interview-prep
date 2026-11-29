create or replace function public.start_interview(
  p_language_slug text,
  p_mode text,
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
  v_count integer;
begin
  if v_user_id is null then
    raise exception 'You must be logged in.';
  end if;

  if p_mode not in ('practice', 'mock') then
    raise exception 'Invalid mode.';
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

  -- Each round needs at least 15 active questions
  for v_round in 1..3 loop
    select count(*) into v_count
    from public.questions
    where language_id = v_language_id and round = v_round and is_active = true;

    if v_count < 15 then
      raise exception 'This language does not have enough questions for round % yet.', v_round;
    end if;
  end loop;

  insert into public.interview_attempts (user_id, language_id, mode, timer_seconds)
  values (v_user_id, v_language_id, p_mode, p_timer_seconds)
  returning id into v_attempt_id;

  -- Pick 15 random questions per round and create the empty answer rows
  with ranked as (
    select id, round,
           row_number() over (partition by round order by random()) as rn
    from public.questions
    where language_id = v_language_id and is_active = true
  ),
  picked as (
    select id, round, rn from ranked where rn <= 15
  )
  insert into public.user_answers (attempt_id, question_id, question_order)
  select v_attempt_id, id, (row_number() over (order by round, rn))::smallint
  from picked;

  return v_attempt_id;
end;
$$;

-- Only logged-in users may call it
revoke execute on function public.start_interview(text, text, integer) from public, anon;
grant execute on function public.start_interview(text, text, integer) to authenticated;