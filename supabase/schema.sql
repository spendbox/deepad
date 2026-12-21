-- On-call calendar: run this once in Supabase → SQL Editor → New query → Run.

create table if not exists public.rosters (
  id          uuid primary key default gen_random_uuid(),
  name        text not null check (char_length(trim(name)) between 1 and 60),
  month       text not null check (month ~ '^\d{4}-(0[1-9]|1[0-2])$'),
  days        smallint[] not null check (cardinality(days) between 1 and 31),
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

create index if not exists rosters_month_idx on public.rosters (month);

-- Keep updated_at fresh on every edit
create or replace function public.touch_updated_at() returns trigger
language plpgsql as $$ begin new.updated_at = now(); return new; end $$;

drop trigger if exists rosters_touch on public.rosters;
create trigger rosters_touch before update on public.rosters
for each row execute function public.touch_updated_at();

-- No login: anyone with the site can read, add, edit and delete
alter table public.rosters enable row level security;

drop policy if exists "public read"   on public.rosters;
drop policy if exists "public insert" on public.rosters;
drop policy if exists "public update" on public.rosters;
drop policy if exists "public delete" on public.rosters;

create policy "public read"   on public.rosters for select using (true);
create policy "public insert" on public.rosters for insert with check (true);
create policy "public update" on public.rosters for update using (true) with check (true);
create policy "public delete" on public.rosters for delete using (true);

grant select, insert, update, delete on public.rosters to anon, authenticated;

-- Live updates: everyone's screen refreshes when someone changes a roster
do $$ begin
  alter publication supabase_realtime add table public.rosters;
exception when duplicate_object then null;
end $$;
