begin;

grant usage on schema fss to anon, authenticated, service_role;
grant select, insert, update, delete
  on table fss.trash_entries
  to anon, authenticated, service_role;

do $$
declare
  trash_id_sequence text;
begin
  trash_id_sequence := pg_get_serial_sequence('fss.trash_entries', 'id');
  if trash_id_sequence is not null then
    execute format(
      'grant usage, select on sequence %s to anon, authenticated, service_role',
      trash_id_sequence
    );
  end if;
end
$$;

alter table fss.trash_entries enable row level security;

drop policy if exists "Allow all actions on trash_entries"
  on fss.trash_entries;
create policy "Allow all actions on trash_entries"
  on fss.trash_entries
  for all
  to anon, authenticated
  using (true)
  with check (true);

notify pgrst, 'reload schema';

commit;
