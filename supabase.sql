-- Copa Verde : à coller une seule fois dans Supabase > SQL Editor > Run
create table if not exists public.cv_docs (
  path text primary key,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.cv_docs enable row level security;
drop policy if exists "cv lecture publique" on public.cv_docs;
drop policy if exists "cv ecriture publique" on public.cv_docs;
create policy "cv lecture publique" on public.cv_docs for select using (true);
create policy "cv ecriture publique" on public.cv_docs for all using (true) with check (true);
grant select, insert, update, delete on public.cv_docs to anon, authenticated;

-- Fusion d'un document (évite d'écraser les changements faits sur un autre appareil)
create or replace function public.cv_merge(p text, patch jsonb) returns void
language sql as $$
  update public.cv_docs set data = data || patch, updated_at = now() where path = p
$$;
grant execute on function public.cv_merge(text, jsonb) to anon, authenticated;

-- Temps réel
do $$ begin
  alter publication supabase_realtime add table public.cv_docs;
exception when duplicate_object then null; end $$;

-- Réglages par défaut
insert into public.cv_docs(path, data) values
 ('meta/config', '{"name":"Copa Verde","date":"2026-12-05","start":"13:00","fields":3,"dur":20,"koDur":20,"pause":5,"groups":4,"ko":8,"price":0}')
on conflict (path) do nothing;
