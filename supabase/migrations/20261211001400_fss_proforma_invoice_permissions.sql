begin;

grant usage on schema fss to anon, authenticated, service_role;
grant select, insert, update, delete on table fss.proforma_invoices
  to anon, authenticated, service_role;

alter table fss.proforma_invoices enable row level security;

drop policy if exists "Allow all actions on proforma_invoices"
  on fss.proforma_invoices;
create policy "Allow all actions on proforma_invoices"
  on fss.proforma_invoices for all to anon, authenticated
  using (true) with check (true);

notify pgrst, 'reload schema';

commit;
