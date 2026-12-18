-- =====================================================================
--  Mon cycle : base de données (Supabase / PostgreSQL)
--  À coller en une fois dans Supabase > SQL Editor > New query > Run.
--  Peut être relancé sans risque : les jours déjà saisis sont conservés.
--
--  Principe : chaque ligne appartient à un compte (user_id) et les règles
--  RLS ne laissent un compte lire ou modifier QUE ses propres lignes.
--  La clé publique de l'application ne donne accès à rien d'autre.
-- =====================================================================

create table if not exists public.cycle_days (
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  date       date not null,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, date)
);

alter table public.cycle_days enable row level security;

drop policy if exists "lire mes jours"      on public.cycle_days;
drop policy if exists "ajouter mes jours"   on public.cycle_days;
drop policy if exists "modifier mes jours"  on public.cycle_days;
drop policy if exists "supprimer mes jours" on public.cycle_days;

create policy "lire mes jours"      on public.cycle_days for select to authenticated using ((select auth.uid()) = user_id);
create policy "ajouter mes jours"   on public.cycle_days for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "modifier mes jours"  on public.cycle_days for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "supprimer mes jours" on public.cycle_days for delete to authenticated using ((select auth.uid()) = user_id);

revoke all on public.cycle_days from anon;
grant select, insert, update, delete on public.cycle_days to authenticated;

-- Petite fonction sans données, appelée par GitHub pour garder la base éveillée.
create or replace function public.ping() returns int language sql stable as $$ select 1 $$;
revoke all on function public.ping() from public;
grant execute on function public.ping() to anon, authenticated;
