create table if not exists public.quiz_backups (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  quiz_hash text not null check (quiz_hash ~ '^[0-9a-f]{64}$'),
  quiz_name text not null check (char_length(quiz_name) between 1 and 30),
  quiz_code text not null,
  created_at timestamptz not null default now(),
  unique (owner_id, quiz_hash)
);

alter table public.quiz_backups enable row level security;

grant select, insert, update, delete on public.quiz_backups to authenticated;

drop policy if exists "Owners manage their quiz backups" on public.quiz_backups;
create policy "Owners manage their quiz backups"
  on public.quiz_backups
  for all
  to authenticated
  using ((select auth.uid()) = owner_id)
  with check ((select auth.uid()) = owner_id);

create table if not exists public.quiz_scores (
  id uuid primary key default gen_random_uuid(),
  quiz_hash text not null check (quiz_hash ~ '^[0-9a-f]{64}$'),
  quiz_name text not null check (char_length(quiz_name) between 1 and 30),
  player_name text not null check (char_length(player_name) between 1 and 30),
  score integer not null check (score between 0 and 100),
  correct_answers integer not null check (correct_answers >= 0),
  question_count integer not null check (question_count between 1 and 48),
  check (correct_answers <= question_count),
  user_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create index if not exists quiz_scores_ranking_idx
  on public.quiz_scores (quiz_hash, score desc, created_at asc);

alter table public.quiz_scores enable row level security;

grant insert on public.quiz_scores to authenticated;

drop policy if exists "Users can submit their own scores" on public.quiz_scores;
create policy "Users can submit their own scores"
  on public.quiz_scores
  for insert
  to authenticated
  with check ((select auth.uid()) = user_id);

create or replace function public.get_quiz_ranking(p_quiz_hash text)
returns table (
  player_name text,
  score integer,
  correct_answers integer,
  question_count integer,
  created_at timestamptz
)
language sql
security definer
set search_path = ''
as $$
  select s.player_name, s.score, s.correct_answers, s.question_count, s.created_at
  from public.quiz_scores as s
  where s.quiz_hash = p_quiz_hash
  order by s.score desc, s.created_at asc
  limit 10;
$$;

revoke all on function public.get_quiz_ranking(text) from public;
grant execute on function public.get_quiz_ranking(text) to anon, authenticated;
