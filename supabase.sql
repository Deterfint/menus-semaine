-- À coller dans Supabase > SQL Editor, puis "Run".
create table if not exists public.menus (
  fam text not null,
  path text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (fam, path)
);

alter table public.menus enable row level security;

-- Chaque appareil envoie sa clé famille dans l'en-tête x-famille :
-- il ne voit et ne modifie que les lignes de cette famille.
drop policy if exists "famille" on public.menus;
create policy "famille" on public.menus
  for all to anon
  using (fam = current_setting('request.headers', true)::json->>'x-famille')
  with check (fam = current_setting('request.headers', true)::json->>'x-famille');

grant select, insert, update, delete on public.menus to anon;
