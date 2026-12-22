-- Jalankan seluruh SQL ini di Supabase Dashboard > SQL Editor.
create table if not exists public.user_app_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.user_app_data enable row level security;

-- Pengguna hanya boleh membaca data miliknya sendiri.
create policy "Users can read own app data"
on public.user_app_data for select
to authenticated
using (auth.uid() = user_id);

-- Pengguna hanya boleh menambahkan data untuk dirinya sendiri.
create policy "Users can insert own app data"
on public.user_app_data for insert
to authenticated
with check (auth.uid() = user_id);

-- Pengguna hanya boleh memperbarui data miliknya sendiri.
create policy "Users can update own app data"
on public.user_app_data for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
