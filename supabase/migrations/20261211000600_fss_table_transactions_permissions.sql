begin;

grant usage on schema fss to anon, authenticated, service_role;
grant select, insert, update, delete
  on table fss.fss_table_transactions
  to anon, authenticated, service_role;

do $$
declare
  transaction_id_sequence text;
begin
  transaction_id_sequence := pg_get_serial_sequence('fss.fss_table_transactions', 'id');
  if transaction_id_sequence is not null then
    execute format(
      'grant usage, select on sequence %s to anon, authenticated, service_role',
      transaction_id_sequence
    );
  end if;
end
$$;

alter table fss.fss_table_transactions enable row level security;

drop policy if exists "Allow all actions on fss_table_transactions"
  on fss.fss_table_transactions;
create policy "Allow all actions on fss_table_transactions"
  on fss.fss_table_transactions
  for all
  to anon, authenticated
  using (true)
  with check (true);

notify pgrst, 'reload schema';

commit;
