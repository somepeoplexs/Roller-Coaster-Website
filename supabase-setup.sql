-- Giant Coaster seats: paste this whole file into Supabase > SQL Editor > New query, then press Run.

-- 1. The riders table: one row per Instagram handle.
create table if not exists public.riders (
  handle     text primary key check (handle ~ '^[a-z0-9._]{1,30}$'),
  seat       integer unique,
  created_at timestamptz not null default now()
);

-- 2. Seats are handed out in boarding order: 1, 2, 3 ... Seat 808 is never given out.
create sequence if not exists public.seat_seq start 1;

create or replace function public.assign_seat()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  new.seat := nextval('public.seat_seq');
  if new.seat = 808 then
    new.seat := nextval('public.seat_seq');
  end if;
  if new.seat > 100000 then
    raise exception 'The train is full';
  end if;
  new.created_at := now();
  return new;
end;
$$;

drop trigger if exists riders_assign_seat on public.riders;
create trigger riders_assign_seat
  before insert on public.riders
  for each row execute function public.assign_seat();

-- 3. Security: anyone can read the list and add themselves. Nobody can edit or delete
--    from the website. You can still edit or delete rows yourself in the Table Editor.
alter table public.riders enable row level security;

drop policy if exists "anyone can see riders" on public.riders;
create policy "anyone can see riders" on public.riders
  for select to anon using (true);

drop policy if exists "anyone can board" on public.riders;
create policy "anyone can board" on public.riders
  for insert to anon with check (true);

grant select, insert on public.riders to anon;
grant usage on sequence public.seat_seq to anon;
