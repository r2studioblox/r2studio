create table if not exists public.orders (
  id bigint generated always as identity primary key,
  code text not null unique,
  roblox_username text not null,
  discord_username text not null,
  category text not null,
  status text not null default 'pending',
  created_at timestamptz not null default now()
);
alter table public.orders enable row level security;
revoke all on public.orders from anon, authenticated;
grant select, insert, delete, update on public.orders to service_role;
