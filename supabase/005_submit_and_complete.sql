-- Save one answer
create or replace function public.submit_answer(
  p_attempt_id uuid,
  p_question_id uuid,
  p_answer_text text,
  p_answer_source text,
  p_time_taken_seconds integer
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_updated integer;
begin
  if auth.uid() is null then
    raise exception 'You must be logged in.';
  end if;

  if p_answer_source not in ('text', 'voice') then
    raise exception 'Invalid answer source.';
  end if;

  if length(coalesce(p_answer_text, '')) > 5000 then
    raise exception 'Answer is too long (maximum 5000 characters).';
  end if;

  update public.user_answers ua
  set answer_text = coalesce(p_answer_text, ''),
      answer_source = p_answer_source,
      time_taken_seconds = greatest(coalesce(p_time_taken_seconds, 0), 0),
      submitted_at = now()
  from public.interview_attempts a
  where ua.attempt_id = a.id
    and a.id = p_attempt_id
    and a.user_id = auth.uid()
    and a.status = 'in_progress'
    and ua.question_id = p_question_id
    and ua.submitted_at is null;

  get diagnostics v_updated = row_count;

  if v_updated = 0 then
    raise exception 'Could not save this answer. It may already be submitted, or the interview is finished.';
  end if;
end;
$$;

-- Mark an interview as completed
create or replace function public.complete_interview(p_attempt_id uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_unanswered integer;
begin
  if auth.uid() is null then
    raise exception 'You must be logged in.';
  end if;

  perform 1
  from public.interview_attempts
  where id = p_attempt_id
    and user_id = auth.uid()
    and status = 'in_progress';

  if not found then
    raise exception 'Interview not found or already finished.';
  end if;

  select count(*) into v_unanswered
  from public.user_answers
  where attempt_id = p_attempt_id and submitted_at is null;

  if v_unanswered > 0 then
    raise exception 'Please answer or skip all questions first.';
  end if;

  update public.interview_attempts
  set status = 'completed', completed_at = now()
  where id = p_attempt_id;
end;
$$;

-- Only logged-in users may call them
revoke execute on function public.submit_answer(uuid, uuid, text, text, integer) from public, anon;
grant execute on function public.submit_answer(uuid, uuid, text, text, integer) to authenticated;

revoke execute on function public.complete_interview(uuid) from public, anon;
grant execute on function public.complete_interview(uuid) to authenticated;