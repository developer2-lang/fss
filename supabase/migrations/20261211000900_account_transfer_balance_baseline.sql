begin;

create or replace function public.fss_adjust_account_balance_month(
  p_account_id bigint,
  p_amount numeric,
  p_month integer
)
returns void
language plpgsql
security definer
set search_path = pg_catalog, public
as $function$
declare
  v_month text;
begin
  if p_account_id is null or p_month is null or p_month < 1 or p_month > 12 then
    return;
  end if;

  v_month := (array['jan','feb','mar','apr','may','jun','jul','aug','sep','oct','nov','dec'])[p_month];
  execute format(
    'update public.fss_bank_accounts
       set balance_%1$s = coalesce(
             balance_%1$s,
             case when $3 = extract(month from current_date)::integer then balance_today end,
             0
           ) + $2,
           balance_today = case
             when $3 = extract(month from current_date)::integer
               then coalesce(balance_%1$s, balance_today, 0) + $2
             else balance_today
           end
     where id = $1',
    v_month
  ) using p_account_id, p_amount, p_month;
end;
$function$;

revoke all on function public.fss_adjust_account_balance_month(bigint, numeric, integer) from public;

notify pgrst, 'reload schema';

commit;
