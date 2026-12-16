begin;

create table if not exists public.app_settings (
  id text primary key default 'iuova_settings',
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.app_settings enable row level security;

do $$
begin
  if not exists (
    select 1
    from pg_policies
    where schemaname = 'public'
      and tablename = 'app_settings'
      and policyname = 'Allow all actions on app_settings'
  ) then
    execute 'create policy "Allow all actions on app_settings" on public.app_settings for all using (true) with check (true)';
  end if;
end $$;

grant select, insert, update on public.app_settings to anon, authenticated;

do $$
begin
  if exists (select 1 from pg_publication where pubname = 'supabase_realtime')
    and not exists (
      select 1
      from pg_publication_tables
      where pubname = 'supabase_realtime'
        and schemaname = 'public'
        and tablename = 'app_settings'
    ) then
    execute 'alter publication supabase_realtime add table public.app_settings';
  end if;
end $$;

commit;
