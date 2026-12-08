-- Run once in the Supabase SQL editor.
create table if not exists public.library (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  prog       jsonb not null default '{}'::jsonb,
  prefs      jsonb not null default '{}'::jsonb,
  books      jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.library enable row level security;

create policy "read own library"   on public.library for select using (auth.uid() = user_id);
create policy "insert own library" on public.library for insert with check (auth.uid() = user_id);
create policy "update own library" on public.library for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "delete own library" on public.library for delete using (auth.uid() = user_id);
