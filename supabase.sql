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

-- Partage en lecture seule (lien #voir=…)
create table if not exists public.shares (
  id text primary key,
  user_id uuid not null unique references auth.users on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.shares enable row level security;
drop policy if exists "lecture publique des partages" on public.shares;
create policy "lecture publique des partages" on public.shares for select using (true);
drop policy if exists "proprio cree son partage" on public.shares;
create policy "proprio cree son partage" on public.shares for insert with check (auth.uid() = user_id);
drop policy if exists "proprio modifie son partage" on public.shares;
create policy "proprio modifie son partage" on public.shares for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "proprio supprime son partage" on public.shares;
create policy "proprio supprime son partage" on public.shares for delete using (auth.uid() = user_id);
grant select on public.shares to anon, authenticated;
grant insert, update, delete on public.shares to authenticated;
