begin;

grant usage on schema fss to anon, authenticated, service_role;
grant select, insert, update, delete
  on table
    fss.fss_table_transactions,
    fss.fss_by_account_transfer
  to anon, authenticated, service_role;

do $$
declare
  table_name text;
  table_sequence text;
begin
  foreach table_name in array array[
    'fss_table_transactions',
    'fss_by_account_transfer'
  ]
  loop
    table_sequence := pg_get_serial_sequence(format('fss.%I', table_name), 'id');
    if table_sequence is not null then
      execute format(
        'grant usage, select on sequence %s to anon, authenticated, service_role',
        table_sequence
      );
    end if;
  end loop;
end
$$;

alter table fss.fss_table_transactions enable row level security;
alter table fss.fss_by_account_transfer enable row level security;

drop policy if exists "Allow all actions on fss_table_transactions"
  on fss.fss_table_transactions;
create policy "Allow all actions on fss_table_transactions"
  on fss.fss_table_transactions
  for all
  to anon, authenticated
  using (true)
  with check (true);

drop policy if exists "Allow all actions on fss_by_account_transfer"
  on fss.fss_by_account_transfer;
create policy "Allow all actions on fss_by_account_transfer"
  on fss.fss_by_account_transfer
  for all
  to anon, authenticated
  using (true)
  with check (true);

grant execute on function fss.fss_account_transfer_upsert(
  text, bigint, bigint, numeric, date, text, text, text, text
) to anon, authenticated, service_role;
grant execute on function fss.fss_account_transfer_set_deleted(
  text, boolean, text
) to anon, authenticated, service_role;
grant execute on function fss.fss_account_transfer_delete(
  text
) to anon, authenticated, service_role;

notify pgrst, 'reload schema';

commit;
