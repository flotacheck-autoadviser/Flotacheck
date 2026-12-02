-- Ejecuta esto en Supabase: SQL Editor > New query > Run
create table if not exists fleet(
  id uuid primary key references auth.users on delete cascade,
  data jsonb not null default '{}',
  updated_at timestamptz default now());
alter table fleet enable row level security;
create policy "flota propia" on fleet for all using (auth.uid()=id) with check (auth.uid()=id);

create table if not exists notices(
  id uuid primary key default gen_random_uuid(),
  owner uuid not null default auth.uid() references auth.users on delete cascade,
  driver_email text not null, driver_name text, vid text, plate text,
  txt text not null, ts bigint not null, key text not null,
  read boolean not null default false,
  unique(owner,key));
alter table notices enable row level security;
create policy "ver avisos" on notices for select using (owner=auth.uid() or driver_email=lower(auth.jwt()->>'email'));
create policy "crear avisos" on notices for insert with check (owner=auth.uid());
create policy "marcar leido" on notices for update using (owner=auth.uid() or driver_email=lower(auth.jwt()->>'email')) with check (owner=auth.uid() or driver_email=lower(auth.jwt()->>'email'));
create policy "borrar avisos" on notices for delete using (owner=auth.uid());
-- el conductor solo puede cambiar el campo "read"
revoke update on notices from authenticated;
grant update(read) on notices to authenticated;
