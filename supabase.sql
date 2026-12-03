-- Run this in Supabase SQL Editor before connecting PesaTrack.
-- The app encrypts each vault payload in the browser with the sync passphrase.
create table if not exists public.pesatrack_vault (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.pesatrack_vault enable row level security;
revoke all on public.pesatrack_vault from anon;
grant select, insert, update on public.pesatrack_vault to authenticated;

drop policy if exists "Read own PesaTrack vault" on public.pesatrack_vault;
create policy "Read own PesaTrack vault" on public.pesatrack_vault
  for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Insert own PesaTrack vault" on public.pesatrack_vault;
create policy "Insert own PesaTrack vault" on public.pesatrack_vault
  for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Update own PesaTrack vault" on public.pesatrack_vault;
create policy "Update own PesaTrack vault" on public.pesatrack_vault
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
