begin;

grant usage on schema fss to anon, authenticated;
grant select, insert, update, delete
  on table fss.fss_outflow_operation_cost
  to anon, authenticated;

do $grant_id_sequence$
declare
  sequence_name text;
begin
  sequence_name := pg_get_serial_sequence('fss.fss_outflow_operation_cost', 'id');
  if sequence_name is not null then
    execute format(
      'grant usage, select on sequence %s to anon, authenticated',
      sequence_name::regclass
    );
  end if;
end
$grant_id_sequence$;

update fss.fss_outflow_operation_cost
set
  jan26 = 0,
  feb26 = 0,
  mar26 = 0,
  apr26 = 0,
  may26 = 0,
  jun26 = 0,
  jul26 = 0,
  aug26 = 0,
  sep26 = 0,
  oct26 = 0,
  nov26 = 0,
  dec26 = 0,
  fy_to_date = 0,
  shares = 0;

commit;
