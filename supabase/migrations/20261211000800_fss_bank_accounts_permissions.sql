begin;

grant usage on schema fss to anon, authenticated, service_role;
grant select, insert, update, delete
  on table fss.fss_bank_accounts
  to anon, authenticated, service_role;

do $$
declare
  bank_account_id_sequence text;
begin
  bank_account_id_sequence := pg_get_serial_sequence('fss.fss_bank_accounts', 'id');
  if bank_account_id_sequence is not null then
    execute format(
      'grant usage, select on sequence %s to anon, authenticated, service_role',
      bank_account_id_sequence
    );
  end if;
end
$$;

alter table fss.fss_bank_accounts enable row level security;

drop policy if exists "Allow all actions on fss_bank_accounts"
  on fss.fss_bank_accounts;
create policy "Allow all actions on fss_bank_accounts"
  on fss.fss_bank_accounts
  for all
  to anon, authenticated
  using (true)
  with check (true);

notify pgrst, 'reload schema';

commit;
