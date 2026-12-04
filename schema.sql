-- Run this whole script in Supabase SQL Editor.
-- Row Level Security ensures each signed-in user can access only their own rows.

create table if not exists public.transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  transaction_date date not null,
  amount numeric(14,2) not null check (amount > 0),
  transaction_type text not null check (transaction_type in ('debit','credit')),
  description text not null,
  category text not null default 'Other',
  source text not null default 'Manual',
  created_at timestamptz not null default now()
);

create index if not exists transactions_user_date_idx
  on public.transactions(user_id, transaction_date desc);

create table if not exists public.settings (
  user_id uuid primary key references auth.users(id) on delete cascade,
  monthly_budget numeric(14,2) not null default 0 check (monthly_budget >= 0),
  updated_at timestamptz not null default now()
);

alter table public.transactions enable row level security;
alter table public.settings enable row level security;

drop policy if exists "Users manage their own transactions" on public.transactions;
create policy "Users manage their own transactions"
on public.transactions for all to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "Users manage their own settings" on public.settings;
create policy "Users manage their own settings"
on public.settings for all to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- Enable Realtime for cross-device updates. If this errors because the table
-- is already in the publication, ignore that specific duplicate-membership error.
alter publication supabase_realtime add table public.transactions;
alter publication supabase_realtime add table public.settings;
