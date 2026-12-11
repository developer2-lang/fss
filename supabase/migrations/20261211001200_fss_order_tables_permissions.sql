begin;

grant usage on schema fss to anon, authenticated, service_role;
grant select, insert, update, delete on table
  fss.fss_table_order_po,
  fss.fss_table_order_departments,
  fss.fss_table_order_payment_terms,
  fss.fss_table_order_details
to anon, authenticated, service_role;

alter table fss.fss_table_order_po enable row level security;
alter table fss.fss_table_order_departments enable row level security;
alter table fss.fss_table_order_payment_terms enable row level security;
alter table fss.fss_table_order_details enable row level security;

drop policy if exists "Allow all actions on fss_table_order_po"
  on fss.fss_table_order_po;
create policy "Allow all actions on fss_table_order_po"
  on fss.fss_table_order_po for all to anon, authenticated
  using (true) with check (true);

drop policy if exists "Allow all actions on fss_table_order_departments"
  on fss.fss_table_order_departments;
create policy "Allow all actions on fss_table_order_departments"
  on fss.fss_table_order_departments for all to anon, authenticated
  using (true) with check (true);

drop policy if exists "Allow all actions on fss_table_order_payment_terms"
  on fss.fss_table_order_payment_terms;
create policy "Allow all actions on fss_table_order_payment_terms"
  on fss.fss_table_order_payment_terms for all to anon, authenticated
  using (true) with check (true);

drop policy if exists "Allow all actions on fss_table_order_details"
  on fss.fss_table_order_details;
create policy "Allow all actions on fss_table_order_details"
  on fss.fss_table_order_details for all to anon, authenticated
  using (true) with check (true);

notify pgrst, 'reload schema';

commit;
