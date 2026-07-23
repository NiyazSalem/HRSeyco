-- Выполните этот SQL в Supabase: Project -> SQL Editor -> New query -> Run

create table if not exists candidates (
  id uuid primary key default gen_random_uuid(),
  full_name text not null,
  phone text,
  email text,
  vacancy text,
  experience text,
  status text default 'Новый',
  photo_base64 text,
  resume_base64 text,
  resume_filename text,
  notes text,
  created_at timestamptz default now()
);

-- Row Level Security выключен, доступ идёт только через серверные функции
-- (ключ service_role используется в Netlify Functions, не в браузере)
alter table candidates enable row level security;

create policy "service role full access"
  on candidates
  for all
  using (true)
  with check (true);
