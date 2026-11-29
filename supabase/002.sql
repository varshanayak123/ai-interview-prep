-- 1. The table
create table public.languages (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  slug text not null unique,          -- used in URLs, e.g. "cpp"
  description text,
  is_active boolean not null default true,
  sort_order int not null default 0,
  created_at timestamptz not null default now()
);

-- 2. Security: logged-in users can only read active languages
alter table public.languages enable row level security;

create policy "Logged-in users can view active languages"
  on public.languages for select
  to authenticated
  using (is_active = true);

grant select on public.languages to authenticated;

-- 3. Starting data
insert into public.languages (name, slug, description, sort_order) values
  ('Python',     'python',     'Syntax, OOP, data structures', 1),
  ('Java',       'java',       'OOP, collections, exceptions', 2),
  ('C',          'c',          'Pointers, memory, fundamentals', 3),
  ('C++',        'cpp',        'STL, classes, memory management', 4),
  ('JavaScript', 'javascript', 'Closures, async, the DOM', 5);