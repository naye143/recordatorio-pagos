-- Recordatorio de pagos: pegá todo esto en Supabase > SQL Editor y tocá "Run".
-- Crea la tabla donde se guardan tus pagos y la carpeta privada para los PDFs.
-- Las reglas hacen que cada cuenta vea y cambie solo lo suyo.

create table if not exists public.estado (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.estado enable row level security;

drop policy if exists "ver lo mio" on public.estado;
drop policy if exists "crear lo mio" on public.estado;
drop policy if exists "cambiar lo mio" on public.estado;
create policy "ver lo mio" on public.estado for select to authenticated using (auth.uid() = user_id);
create policy "crear lo mio" on public.estado for insert to authenticated with check (auth.uid() = user_id);
create policy "cambiar lo mio" on public.estado for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

insert into storage.buckets (id, name, public)
values ('archivos', 'archivos', false)
on conflict (id) do nothing;

drop policy if exists "archivos: ver los mios" on storage.objects;
drop policy if exists "archivos: subir los mios" on storage.objects;
drop policy if exists "archivos: cambiar los mios" on storage.objects;
drop policy if exists "archivos: borrar los mios" on storage.objects;
create policy "archivos: ver los mios" on storage.objects for select to authenticated
  using (bucket_id = 'archivos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "archivos: subir los mios" on storage.objects for insert to authenticated
  with check (bucket_id = 'archivos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "archivos: cambiar los mios" on storage.objects for update to authenticated
  using (bucket_id = 'archivos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "archivos: borrar los mios" on storage.objects for delete to authenticated
  using (bucket_id = 'archivos' and (storage.foldername(name))[1] = auth.uid()::text);
