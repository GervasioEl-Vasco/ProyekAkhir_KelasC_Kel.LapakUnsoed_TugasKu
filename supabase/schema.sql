-- Jalankan skrip ini di Supabase SQL Editor untuk membuat tabel `tugas`.
create extension if not exists pgcrypto;

create table if not exists public.tugas (
  id uuid primary key default gen_random_uuid(),
  nama text not null,
  selesai boolean not null default false,
  created_at timestamptz not null default now()
);

alter table public.tugas enable row level security;

-- Berikan hak tabel kepada role publik (anon) agar publishable key dapat
-- mengakses REST API. Row level security tetap mengatur operasi yang diizinkan.
grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on table public.tugas to anon, authenticated;

-- Kebijakan akses publik untuk demo TugasKu tanpa login.
-- Untuk produksi dengan autentikasi pengguna, batasi dengan auth.uid().
drop policy if exists "Izinkan baca semua tugas" on public.tugas;
create policy "Izinkan baca semua tugas"
  on public.tugas for select
  using (true);

drop policy if exists "Izinkan tambah tugas" on public.tugas;
create policy "Izinkan tambah tugas"
  on public.tugas for insert
  with check (true);

drop policy if exists "Izinkan ubah tugas" on public.tugas;
create policy "Izinkan ubah tugas"
  on public.tugas for update
  using (true)
  with check (true);

drop policy if exists "Izinkan hapus tugas" on public.tugas;
create policy "Izinkan hapus tugas"
  on public.tugas for delete
  using (true);
