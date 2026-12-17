create table if not exists public.pulls (
  id bigint generated always as identity primary key,
  sport text not null,
  rarity text not null check (rarity in ('N','R','SR','SSR')),
  created_at timestamptz not null default now()
);

alter table public.pulls enable row level security;

-- 누구나 뽑기 결과를 기록하고 집계를 읽을 수 있음
create policy "anon insert" on public.pulls for insert to anon with check (true);
create policy "anon read" on public.pulls for select to anon using (true);
