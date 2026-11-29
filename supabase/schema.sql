-- FinanceHub: tabla de datos por usuario y función para eliminar la cuenta.
-- Pégalo completo en Supabase → SQL Editor → New query → Run. Se puede ejecutar más de una vez.

create table if not exists public.fh_state (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.fh_state enable row level security;

-- Cada persona solo puede ver y cambiar sus propios datos.
drop policy if exists "fh_state_select_own" on public.fh_state;
drop policy if exists "fh_state_insert_own" on public.fh_state;
drop policy if exists "fh_state_update_own" on public.fh_state;
drop policy if exists "fh_state_delete_own" on public.fh_state;

create policy "fh_state_select_own" on public.fh_state
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "fh_state_insert_own" on public.fh_state
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "fh_state_update_own" on public.fh_state
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "fh_state_delete_own" on public.fh_state
  for delete to authenticated using ((select auth.uid()) = user_id);

revoke all on public.fh_state from anon;
grant select, insert, update, delete on public.fh_state to authenticated;

-- "Eliminar mi cuenta": borra al usuario que la llama y, en cascada, sus datos.
create or replace function public.delete_my_account()
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if auth.uid() is null then
    raise exception 'not authenticated';
  end if;
  delete from auth.users where id = auth.uid();
end;
$$;

revoke all on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
