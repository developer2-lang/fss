begin;

grant usage on schema fss to anon, authenticated, service_role;
grant select, insert, update, delete
  on table
    fss.fss_by_account_transfer,
    fss.fss_cash_flow_statement,
    fss.fss_outflow_oc_office_variable
  to anon, authenticated, service_role;

do $$
declare
  table_name text;
  table_sequence text;
begin
  foreach table_name in array array[
    'fss_by_account_transfer',
    'fss_cash_flow_statement',
    'fss_outflow_oc_office_variable'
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

alter table fss.fss_by_account_transfer enable row level security;
alter table fss.fss_cash_flow_statement enable row level security;
alter table fss.fss_outflow_oc_office_variable enable row level security;

drop policy if exists "Allow all actions on fss_by_account_transfer"
  on fss.fss_by_account_transfer;
create policy "Allow all actions on fss_by_account_transfer"
  on fss.fss_by_account_transfer
  for all
  to anon, authenticated
  using (true)
  with check (true);

drop policy if exists "Allow all actions on fss_cash_flow_statement"
  on fss.fss_cash_flow_statement;
create policy "Allow all actions on fss_cash_flow_statement"
  on fss.fss_cash_flow_statement
  for all
  to anon, authenticated
  using (true)
  with check (true);

drop policy if exists "Allow all actions on fss_outflow_oc_office_variable"
  on fss.fss_outflow_oc_office_variable;
create policy "Allow all actions on fss_outflow_oc_office_variable"
  on fss.fss_outflow_oc_office_variable
  for all
  to anon, authenticated
  using (true)
  with check (true);

notify pgrst, 'reload schema';

commit;
