create table public.ai_usage_log (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users (id) on delete cascade,
  created_at timestamptz not null default now()
);

create index ai_usage_log_user_time_idx on public.ai_usage_log (user_id, created_at desc);
create index ai_usage_log_time_idx on public.ai_usage_log (created_at desc);

alter table public.ai_usage_log enable row level security;
revoke all on public.ai_usage_log from anon, authenticated;

-- Every real AI evaluation (not skipped answers) adds one row automatically
create or replace function public.log_ai_usage()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if new.model is distinct from 'none (skipped)' then
    insert into public.ai_usage_log (user_id)
    select a.user_id
    from public.interview_attempts a
    where a.id = new.attempt_id;
  end if;
  return new;
end;
$$;

create trigger evaluation_results_log_usage
  after insert on public.evaluation_results
  for each row execute function public.log_ai_usage();

-- Copy what already exists so today's counts stay correct
insert into public.ai_usage_log (user_id, created_at)
select a.user_id, er.created_at
from public.evaluation_results er
join public.interview_attempts a on a.id = er.attempt_id
where er.model is distinct from 'none (skipped)';