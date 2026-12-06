create or replace view public.admin_question_counts as
select language_id,
       round,
       count(*) as total,
       count(*) filter (where is_active) as active_count
from public.questions
group by language_id, round;

-- Only the server (secret key) may read it, never browsers
revoke all on public.admin_question_counts from anon, authenticated;
grant select on public.admin_question_counts to service_role;