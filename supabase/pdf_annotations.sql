-- TOPIK Tracker: PDF annotations (run once in Supabase SQL Editor)
create table if not exists public.pdf_annotations (
  user_id uuid not null references auth.users(id) on delete cascade,
  stage_id integer not null check (stage_id between 1 and 4),
  payload jsonb not null default '{"pages":{}}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, stage_id)
);
alter table public.pdf_annotations enable row level security;
drop policy if exists "Users can read own PDF annotations" on public.pdf_annotations;
create policy "Users can read own PDF annotations" on public.pdf_annotations
  for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Users can insert own PDF annotations" on public.pdf_annotations;
create policy "Users can insert own PDF annotations" on public.pdf_annotations
  for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Users can update own PDF annotations" on public.pdf_annotations;
create policy "Users can update own PDF annotations" on public.pdf_annotations
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update on public.pdf_annotations to authenticated;
