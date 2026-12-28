-- Wardrobe valet: account storage.
-- Paste this whole file into the Supabase SQL editor and run it once.
-- Safe to run again: it replaces the policies and the function.

create table if not exists public.records (
  user_id    uuid    not null default auth.uid() references auth.users (id) on delete cascade,
  id         text    not null check (id ~ '^[A-Za-z0-9_-]{1,60}$'),
  kind       text    not null check (kind in ('item', 'event', 'trip', 'look')),
  data       jsonb   not null check (octet_length(data::text) < 262144),
  updated_at bigint  not null default 0,
  primary key (user_id, id)
);

-- Row level security: without this, anyone holding the publishable key could read every row.
alter table public.records enable row level security;
alter table public.records force row level security;

drop policy if exists "read own records"   on public.records;
drop policy if exists "add own records"    on public.records;
drop policy if exists "change own records" on public.records;
drop policy if exists "remove own records" on public.records;

create policy "read own records"   on public.records for select to authenticated using ((select auth.uid()) = user_id);
create policy "add own records"    on public.records for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "change own records" on public.records for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "remove own records" on public.records for delete to authenticated using ((select auth.uid()) = user_id);

-- Signed-out visitors get nothing; signed-in users get only what the policies allow.
revoke all on public.records from anon;
grant select, insert, update, delete on public.records to authenticated;

-- "Delete my account": removes the signed-in user. Their records go with them (on delete cascade).
create or replace function public.delete_my_account()
returns void
language sql
security definer
set search_path = ''
as $$
  delete from auth.users where id = (select auth.uid());
$$;

revoke all on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
