create table if not exists public.app_state (
  id text primary key,
  state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.app_state enable row level security;

drop policy if exists "global app_state read" on public.app_state;
drop policy if exists "global app_state write" on public.app_state;

create policy "global app_state read"
  on public.app_state
  for select
  using (id = 'global');

create policy "global app_state write"
  on public.app_state
  for all
  using (id = 'global')
  with check (id = 'global');

grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on public.app_state to anon, authenticated;

do $$
begin
  alter publication supabase_realtime add table public.app_state;
exception when duplicate_object then null;
end $$;

-- Modo simple compartido:
-- Todos los usuarios con la URL publicada y la anon key comparten el registro id = 'global'.
-- Para login o grupos despues, cambia estas policies por checks de auth.uid() y membresias.
