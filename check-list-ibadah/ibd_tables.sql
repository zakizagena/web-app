-- =====================================================================
-- Check List IBADAH ANDA : tabel Supabase (Tahap 1)
-- Jalankan sekali di Supabase: SQL Editor -> New query -> tempel -> Run.
-- Aman dijalankan ulang (memakai IF NOT EXISTS / DROP POLICY IF EXISTS).
-- Asumsi: public.users.id bertipe uuid (sama seperti tabel tilawah_logs).
-- =====================================================================

-- 1) Kelompok (Dzikir, Sholat, dst.) milik tiap akun
create table if not exists public.ibd_groups (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null references public.users(id) on delete cascade,
  name        text not null,
  icon        text,
  color       text,
  arab        text,
  sort        integer not null default 0,
  hidden      boolean not null default false,
  seed_key    text,
  created_at  timestamptz not null default now()
);

-- 2) Item check list (jenis: 'check' = centang, 'count' = target hitungan)
create table if not exists public.ibd_items (
  id           uuid primary key default gen_random_uuid(),
  user_id      uuid not null references public.users(id) on delete cascade,
  group_id     uuid not null references public.ibd_groups(id) on delete cascade,
  name         text not null,
  kind         text not null default 'check' check (kind in ('check','count')),
  target       numeric,
  unit         text,
  note         text,
  arab         text,
  arab_verify  boolean not null default false,
  sort         integer not null default 0,
  active       boolean not null default true,
  seed_key     text,
  created_at   timestamptz not null default now()
);

-- 3) Riwayat centang per tanggal dan per akun (satu baris per item per hari)
create table if not exists public.ibd_checks (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null references public.users(id) on delete cascade,
  item_id     uuid not null references public.ibd_items(id) on delete cascade,
  day         date not null,
  done        boolean not null default false,
  count       numeric not null default 0,
  created_at  timestamptz not null default now(),
  unique (item_id, day)
);

create index if not exists ibd_groups_user_idx on public.ibd_groups (user_id, sort);
create index if not exists ibd_items_user_idx  on public.ibd_items  (user_id, group_id, sort);
create index if not exists ibd_checks_user_day on public.ibd_checks (user_id, day);

-- 4) RLS + policy: mengikuti pola tabel template (akses lewat publishable/anon key,
--    pemisahan data per akun dilakukan aplikasi lewat user_id).
alter table public.ibd_groups enable row level security;
alter table public.ibd_items  enable row level security;
alter table public.ibd_checks enable row level security;

drop policy if exists ibd_groups_all on public.ibd_groups;
drop policy if exists ibd_items_all  on public.ibd_items;
drop policy if exists ibd_checks_all on public.ibd_checks;

create policy ibd_groups_all on public.ibd_groups for all to anon, authenticated using (true) with check (true);
create policy ibd_items_all  on public.ibd_items  for all to anon, authenticated using (true) with check (true);
create policy ibd_checks_all on public.ibd_checks for all to anon, authenticated using (true) with check (true);

grant select, insert, update, delete on public.ibd_groups, public.ibd_items, public.ibd_checks to anon, authenticated;
