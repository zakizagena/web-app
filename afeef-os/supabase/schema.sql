-- AFEEF-OS: sudah diterapkan ke database (migrasi afeef_os_init). Disimpan sebagai dokumentasi.
create table public.afeef_members (
  user_id uuid primary key references auth.users(id) on delete cascade,
  name text not null,
  role text not null check (role in ('parent','student'))
);
create table public.afeef_items (
  key text primary key check (length(key) < 200),
  value jsonb not null check (pg_column_size(value) < 200000),
  updated_at timestamptz not null default now(),
  updated_by uuid
);
alter table public.afeef_members enable row level security;
alter table public.afeef_items enable row level security;
revoke all on public.afeef_members, public.afeef_items from anon, authenticated;
grant select on public.afeef_members to authenticated;
grant select, insert, update, delete on public.afeef_items to authenticated;

create schema if not exists afeef_private;
grant usage on schema afeef_private to authenticated;
create function afeef_private.my_role() returns text
  language sql stable security definer set search_path = ''
  as $$ select role from public.afeef_members where user_id = auth.uid() $$;
revoke all on function afeef_private.my_role() from public;
grant execute on function afeef_private.my_role() to authenticated;

create policy afeef_member_self on public.afeef_members for select to authenticated
  using (user_id = auth.uid());
-- cfg: (anggaran) dan inc: (dana masuk) hanya orang tua
create policy afeef_items_read on public.afeef_items for select to authenticated
  using (afeef_private.my_role() is not null);
create policy afeef_items_insert on public.afeef_items for insert to authenticated
  with check (afeef_private.my_role() = 'parent' or (afeef_private.my_role() = 'student' and key !~ '^(cfg|inc):'));
create policy afeef_items_update on public.afeef_items for update to authenticated
  using (afeef_private.my_role() = 'parent' or (afeef_private.my_role() = 'student' and key !~ '^(cfg|inc):'))
  with check (afeef_private.my_role() = 'parent' or (afeef_private.my_role() = 'student' and key !~ '^(cfg|inc):'));
create policy afeef_items_delete on public.afeef_items for delete to authenticated
  using (afeef_private.my_role() = 'parent' or (afeef_private.my_role() = 'student' and key !~ '^(cfg|inc):'));

create function afeef_private.stamp() returns trigger language plpgsql set search_path = ''
  as $$ begin new.updated_at := now(); new.updated_by := auth.uid(); return new; end $$;
create trigger afeef_items_stamp before insert or update on public.afeef_items
  for each row execute function afeef_private.stamp();
alter publication supabase_realtime add table public.afeef_items;
