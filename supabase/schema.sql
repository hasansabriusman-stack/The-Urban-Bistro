create extension if not exists pgcrypto;

create table if not exists public.admins (
  email text primary key
);

create table if not exists public.reviews (
  id uuid primary key default gen_random_uuid(),
  customer_name text not null check (char_length(customer_name) between 1 and 80),
  rating int not null check (rating between 1 and 5),
  review text not null check (char_length(review) between 1 and 1000),
  approved boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.reservations (
  id uuid primary key default gen_random_uuid(),
  customer_name text not null,
  email text not null,
  reservation_date date not null,
  reservation_time time not null,
  guests int not null check (guests between 1 and 20),
  created_at timestamptz not null default now()
);

create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  customer_name text not null,
  phone text,
  items jsonb not null,
  total numeric(10,2) not null check (total >= 0),
  status text not null default 'new',
  created_at timestamptz not null default now()
);

alter table public.admins enable row level security;
alter table public.reviews enable row level security;
alter table public.reservations enable row level security;
alter table public.orders enable row level security;

-- Public visitors can submit reviews, but only approved reviews are readable.
create policy "Public can submit reviews" on public.reviews
  for insert to anon, authenticated with check (approved = false);
create policy "Public can read approved reviews" on public.reviews
  for select to anon, authenticated using (approved = true);

-- Only signed-in email addresses explicitly listed in admins can manage moderation.
create policy "Admins can read all reviews" on public.reviews
  for select to authenticated using (
    exists (select 1 from public.admins a where lower(a.email) = lower(auth.jwt() ->> 'email'))
  );
create policy "Admins can update reviews" on public.reviews
  for update to authenticated using (
    exists (select 1 from public.admins a where lower(a.email) = lower(auth.jwt() ->> 'email'))
  ) with check (
    exists (select 1 from public.admins a where lower(a.email) = lower(auth.jwt() ->> 'email'))
  );
create policy "Admins can delete reviews" on public.reviews
  for delete to authenticated using (
    exists (select 1 from public.admins a where lower(a.email) = lower(auth.jwt() ->> 'email'))
  );

create policy "Public can request reservations" on public.reservations
  for insert to anon, authenticated with check (true);
create policy "Admins can read reservations" on public.reservations
  for select to authenticated using (
    exists (select 1 from public.admins a where lower(a.email) = lower(auth.jwt() ->> 'email'))
  );

create policy "Public can place orders" on public.orders
  for insert to anon, authenticated with check (true);
create policy "Admins can read orders" on public.orders
  for select to authenticated using (
    exists (select 1 from public.admins a where lower(a.email) = lower(auth.jwt() ->> 'email'))
  );
create policy "Admins can update orders" on public.orders
  for update to authenticated using (
    exists (select 1 from public.admins a where lower(a.email) = lower(auth.jwt() ->> 'email'))
  ) with check (
    exists (select 1 from public.admins a where lower(a.email) = lower(auth.jwt() ->> 'email'))
  );

-- Do not expose admin email records to public visitors.

-- Allow a signed-in user to verify only their own admin email entry.
create policy "Admins can verify own email" on public.admins
  for select to authenticated using (lower(email) = lower(auth.jwt() ->> 'email'));
