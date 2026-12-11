begin;

alter table public.fss_bank_accounts
  add column if not exists balance_today numeric(15,2),
  add column if not exists balance_jan numeric(15,2),
  add column if not exists balance_feb numeric(15,2),
  add column if not exists balance_mar numeric(15,2),
  add column if not exists balance_apr numeric(15,2),
  add column if not exists balance_may numeric(15,2),
  add column if not exists balance_jun numeric(15,2),
  add column if not exists balance_jul numeric(15,2),
  add column if not exists balance_aug numeric(15,2),
  add column if not exists balance_sep numeric(15,2),
  add column if not exists balance_oct numeric(15,2),
  add column if not exists balance_nov numeric(15,2),
  add column if not exists balance_dec numeric(15,2);

update public.fss_bank_accounts
set balance_dec = balance_today
where balance_dec is null
  and balance_today is not null;

notify pgrst, 'reload schema';

commit;
