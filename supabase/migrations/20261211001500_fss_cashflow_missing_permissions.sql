begin;

grant usage on schema fss to anon, authenticated, service_role;

grant select, insert, update, delete
  on table fss.fss_outflow_oc_office_fixed
  to anon, authenticated, service_role;

do $$
declare
  office_fixed_id_sequence text;
begin
  office_fixed_id_sequence := pg_get_serial_sequence('fss.fss_outflow_oc_office_fixed', 'id');
  if office_fixed_id_sequence is not null then
    execute format(
      'grant usage, select on sequence %s to anon, authenticated, service_role',
      office_fixed_id_sequence
    );
  end if;
end
$$;

grant select
  on table fss.fss_cash_outflow
  to anon, authenticated, service_role;

notify pgrst, 'reload schema';

commit;
