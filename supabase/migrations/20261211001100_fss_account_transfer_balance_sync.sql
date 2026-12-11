begin;

alter table fss.fss_bank_accounts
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

do $$
declare
  current_month text;
  current_balance_column text;
begin
  current_month := (array['jan','feb','mar','apr','may','jun','jul','aug','sep','oct','nov','dec'])[extract(month from current_date)::integer];
  current_balance_column := 'balance_' || current_month;
  execute format(
    'update fss.fss_bank_accounts
       set %1$I = balance_today
     where %1$I is null and balance_today is not null',
    current_balance_column
  );
end
$$;

create or replace function fss.fss_adjust_account_balance_month(
  p_account_id bigint,
  p_amount numeric,
  p_month integer
)
returns void
language plpgsql
security definer
set search_path = pg_catalog, fss
as $function$
declare
  v_month text;
  v_column text;
begin
  if p_account_id is null or p_month is null or p_month < 1 or p_month > 12 then
    return;
  end if;

  v_month := (array['jan','feb','mar','apr','may','jun','jul','aug','sep','oct','nov','dec'])[p_month];
  v_column := 'balance_' || v_month;
  execute format(
    'update fss.fss_bank_accounts
       set %1$I = coalesce(
             %1$I,
             case when $3 = extract(month from current_date)::integer then balance_today end,
             0
           ) + $2,
           balance_today = case
             when $3 = extract(month from current_date)::integer
               then coalesce(%1$I, balance_today, 0) + $2
             else balance_today
           end
     where id = $1',
    v_column
  ) using p_account_id, p_amount, p_month;
end;
$function$;

revoke all on function fss.fss_adjust_account_balance_month(bigint, numeric, integer) from public;

create or replace function fss.fss_sync_transfer_account_balances()
returns trigger
language plpgsql
security definer
set search_path = pg_catalog, fss
as $function$
declare
  v_old_active boolean := false;
  v_new_active boolean := false;
  v_old_amount numeric := 0;
  v_new_amount numeric := 0;
begin
  if tg_op <> 'INSERT' then
    v_old_active := coalesce(
      upper(btrim(old.transaction_type)) = 'TRANSFER' and upper(btrim(old.status)) = 'ACTIVE',
      false
    );
    v_old_amount := abs(coalesce(old.net_cash, old.taxable_amount, 0));
  end if;
  if tg_op <> 'DELETE' then
    v_new_active := coalesce(
      upper(btrim(new.transaction_type)) = 'TRANSFER' and upper(btrim(new.status)) = 'ACTIVE',
      false
    );
    v_new_amount := abs(coalesce(new.net_cash, new.taxable_amount, 0));
  end if;

  if v_old_active or v_new_active then
    if tg_op = 'INSERT' then
      perform id
      from fss.fss_bank_accounts
      where id = any(array[new.transfer_from_account_id, new.transfer_to_account_id]::bigint[])
      order by id
      for update;
    elsif tg_op = 'DELETE' then
      perform id
      from fss.fss_bank_accounts
      where id = any(array[old.transfer_from_account_id, old.transfer_to_account_id]::bigint[])
      order by id
      for update;
    else
      perform id
      from fss.fss_bank_accounts
      where id = any(array[
        old.transfer_from_account_id,
        old.transfer_to_account_id,
        new.transfer_from_account_id,
        new.transfer_to_account_id
      ]::bigint[])
      order by id
      for update;
    end if;
  end if;

  if v_old_active then
    perform fss.fss_adjust_account_balance_month(
      old.transfer_from_account_id,
      v_old_amount,
      extract(month from old.transaction_date)::integer
    );
    perform fss.fss_adjust_account_balance_month(
      old.transfer_to_account_id,
      -v_old_amount,
      extract(month from old.transaction_date)::integer
    );
  end if;

  if v_new_active then
    perform fss.fss_adjust_account_balance_month(
      new.transfer_from_account_id,
      -v_new_amount,
      extract(month from new.transaction_date)::integer
    );
    perform fss.fss_adjust_account_balance_month(
      new.transfer_to_account_id,
      v_new_amount,
      extract(month from new.transaction_date)::integer
    );
  end if;

  if tg_op = 'DELETE' then
    return old;
  end if;
  return new;
end;
$function$;

revoke all on function fss.fss_sync_transfer_account_balances() from public;

drop trigger if exists fss_sync_transfer_account_balances
  on fss.fss_table_transactions;
create trigger fss_sync_transfer_account_balances
  after insert or update or delete on fss.fss_table_transactions
  for each row
  execute function fss.fss_sync_transfer_account_balances();

notify pgrst, 'reload schema';

commit;
