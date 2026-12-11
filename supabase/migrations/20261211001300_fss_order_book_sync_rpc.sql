begin;

create or replace function fss.fss_sync_order_books(p_rows jsonb)
returns void
language sql
security definer
set search_path = pg_catalog, fss, public
as $function$
  select public.fss_sync_order_books(p_rows);
$function$;

revoke all on function fss.fss_sync_order_books(jsonb) from public;
grant execute on function fss.fss_sync_order_books(jsonb) to anon, authenticated;

notify pgrst, 'reload schema';

commit;
