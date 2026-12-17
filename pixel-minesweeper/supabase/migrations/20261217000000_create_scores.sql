-- 픽셀 지뢰찾기 리더보드
create table if not exists public.scores (
  id          bigint generated always as identity primary key,
  name        text        not null check (char_length(name) between 1 and 12),
  difficulty  text        not null check (difficulty in ('easy','normal','hard')),
  seconds     integer     not null check (seconds between 1 and 999),
  created_at  timestamptz not null default now()
);

create index if not exists scores_rank_idx on public.scores (difficulty, seconds);

alter table public.scores enable row level security;

-- 누구나 읽고 기록할 수 있음 (수정/삭제는 불가)
create policy "scores are readable by everyone"
  on public.scores for select using (true);

create policy "anyone can submit a score"
  on public.scores for insert with check (true);
