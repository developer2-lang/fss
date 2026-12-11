begin;

alter table fss.proforma_invoices
  add column if not exists outstanding numeric(14, 2);

notify pgrst, 'reload schema';

commit;
