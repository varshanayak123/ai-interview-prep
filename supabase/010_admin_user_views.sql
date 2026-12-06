-- One row per user: interview totals
create or replace view public.admin_user_stats as
select user_id,
       count(*) as attempts_total,
       count(*) filter (where status = 'completed') as attempts_completed,
       max(started_at) as last_attempt_at
from public.interview_attempts
group by user_id;

-- One row per attempt: progress and average score
create or replace view public.admin_attempt_stats as
select a.id as attempt_id,
       a.user_id,
       l.name as language_name,
       a.mode,
       a.kind,
       a.status,
       a.started_at,
       a.completed_at,
       count(ua.id) as answers_total,
       count(ua.submitted_at) as answers_submitted,
       count(er.id) as evaluated,
       round(avg(er.score), 2) as avg_score
from public.interview_attempts a
join public.languages l on l.id = a.language_id
left join public.user_answers ua on ua.attempt_id = a.id
left join public.evaluation_results er on er.user_answer_id = ua.id
group by a.id, l.name;

-- Only the server (secret key) may read them, never browsers
revoke all on public.admin_user_stats from anon, authenticated;
revoke all on public.admin_attempt_stats from anon, authenticated;
grant select on public.admin_user_stats to service_role;
grant select on public.admin_attempt_stats to service_role;