begin;

drop view if exists public.fss_by_account_credited_debited;

create view public.fss_by_account_credited_debited
with (security_invoker = true)
as
with active_transactions as (
  select
    financial_year,
    account_name,
    upper(trim(transaction_type)) as transaction_type,
    extract(month from transaction_date)::integer as month_number,
    abs(net_cash) as amount
  from public.fss_table_transactions
  where status = 'Active'
    and account_name is not null
    and upper(trim(transaction_type)) in ('INFLOW', 'OUTFLOW')

  union all

  select
    financial_year,
    transfer_from_account_name as account_name,
    'DEBITED'::text as transaction_type,
    extract(month from transaction_date)::integer as month_number,
    abs(net_cash) as amount
  from public.fss_table_transactions
  where status = 'Active'
    and upper(trim(transaction_type)) = 'TRANSFER'
    and transfer_from_account_name is not null

  union all

  select
    financial_year,
    transfer_to_account_name as account_name,
    'CREDITED'::text as transaction_type,
    extract(month from transaction_date)::integer as month_number,
    abs(net_cash) as amount
  from public.fss_table_transactions
  where status = 'Active'
    and upper(trim(transaction_type)) = 'TRANSFER'
    and transfer_to_account_name is not null
),
account_list as (
  select distinct financial_year, account_name
  from active_transactions
),
financial_years as (
  select distinct financial_year
  from active_transactions
),
transaction_types as (
  select *
  from (values
    ('CREDITED'::text, 'INFLOW'::text),
    ('DEBITED'::text, 'OUTFLOW'::text)
  ) as types(display_type, source_type)
),
monthly_totals as (
  select
    financial_year,
    account_name,
    transaction_type,
    sum(amount) filter (where month_number = 1) as jan,
    sum(amount) filter (where month_number = 2) as feb,
    sum(amount) filter (where month_number = 3) as mar,
    sum(amount) filter (where month_number = 4) as apr,
    sum(amount) filter (where month_number = 5) as may,
    sum(amount) filter (where month_number = 6) as jun,
    sum(amount) filter (where month_number = 7) as jul,
    sum(amount) filter (where month_number = 8) as aug,
    sum(amount) filter (where month_number = 9) as sep,
    sum(amount) filter (where month_number = 10) as oct,
    sum(amount) filter (where month_number = 11) as nov,
    sum(amount) filter (where month_number = 12) as dec,
    sum(amount) as fy_total
  from active_transactions
  group by financial_year, account_name, transaction_type
),
account_rows as (
  select
    'ACCOUNT'::text as row_kind,
    account_list.financial_year,
    account_list.account_name,
    transaction_types.display_type as transaction_type,
    monthly_totals.jan,
    monthly_totals.feb,
    monthly_totals.mar,
    monthly_totals.apr,
    monthly_totals.may,
    monthly_totals.jun,
    monthly_totals.jul,
    monthly_totals.aug,
    monthly_totals.sep,
    monthly_totals.oct,
    monthly_totals.nov,
    monthly_totals.dec,
    monthly_totals.fy_total
  from account_list
  cross join transaction_types
  left join monthly_totals
    on monthly_totals.financial_year = account_list.financial_year
   and monthly_totals.account_name = account_list.account_name
   and monthly_totals.transaction_type =
       case transaction_types.display_type
         when 'CREDITED' then 'CREDITED'
         else 'DEBITED'
       end
),
overall_totals as (
  select
    financial_year,
    case transaction_type
      when 'INFLOW' then 'CREDITED'
      when 'OUTFLOW' then 'DEBITED'
      else transaction_type
    end as transaction_type,
    sum(amount) filter (where month_number = 1) as jan,
    sum(amount) filter (where month_number = 2) as feb,
    sum(amount) filter (where month_number = 3) as mar,
    sum(amount) filter (where month_number = 4) as apr,
    sum(amount) filter (where month_number = 5) as may,
    sum(amount) filter (where month_number = 6) as jun,
    sum(amount) filter (where month_number = 7) as jul,
    sum(amount) filter (where month_number = 8) as aug,
    sum(amount) filter (where month_number = 9) as sep,
    sum(amount) filter (where month_number = 10) as oct,
    sum(amount) filter (where month_number = 11) as nov,
    sum(amount) filter (where month_number = 12) as dec,
    sum(amount) as fy_total
  from active_transactions
  group by financial_year,
    case transaction_type
      when 'INFLOW' then 'CREDITED'
      when 'OUTFLOW' then 'DEBITED'
      else transaction_type
    end
),
total_rows as (
  select
    'TOTAL'::text as row_kind,
    financial_years.financial_year,
    case
      when transaction_types.display_type = 'CREDITED' then 'TOTAL CREDITED'
      else 'TOTAL DEBITED'
    end as account_name,
    transaction_types.display_type as transaction_type,
    overall_totals.jan,
    overall_totals.feb,
    overall_totals.mar,
    overall_totals.apr,
    overall_totals.may,
    overall_totals.jun,
    overall_totals.jul,
    overall_totals.aug,
    overall_totals.sep,
    overall_totals.oct,
    overall_totals.nov,
    overall_totals.dec,
    overall_totals.fy_total
  from financial_years
  cross join transaction_types
  left join overall_totals
    on overall_totals.financial_year = financial_years.financial_year
   and overall_totals.transaction_type = transaction_types.display_type
)
select * from account_rows
union all
select * from total_rows;

grant select on public.fss_by_account_credited_debited to anon, authenticated;

notify pgrst, 'reload schema';

commit;
