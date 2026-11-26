-- À coller dans Supabase : SQL Editor → New query → Run
create table if not exists public.collections (
  user_id uuid primary key references auth.users (id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.collections enable row level security;

create policy "lire sa collection" on public.collections
  for select using (auth.uid() = user_id);
create policy "créer sa collection" on public.collections
  for insert with check (auth.uid() = user_id);
create policy "modifier sa collection" on public.collections
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);

grant usage on schema public to authenticated;
grant select, insert, update on public.collections to authenticated;
