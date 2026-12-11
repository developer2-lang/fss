begin;

create table if not exists fss.fss_order_book_design (
  id uuid primary key default gen_random_uuid(),
  client_name text not null,
  jan numeric(15,2) not null default 0,
  feb numeric(15,2) not null default 0,
  mar numeric(15,2) not null default 0,
  apr numeric(15,2) not null default 0,
  may numeric(15,2) not null default 0,
  jun numeric(15,2) not null default 0,
  jul numeric(15,2) not null default 0,
  aug numeric(15,2) not null default 0,
  sep numeric(15,2) not null default 0,
  oct numeric(15,2) not null default 0,
  nov numeric(15,2) not null default 0,
  dec numeric(15,2) not null default 0,
  fy_to_date numeric(15,2) not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint fss_order_book_design_client_name_key unique (client_name)
);

create table if not exists fss.fss_order_book_engineering (
  id uuid primary key default gen_random_uuid(),
  client_name text not null,
  jan numeric(15,2) not null default 0,
  feb numeric(15,2) not null default 0,
  mar numeric(15,2) not null default 0,
  apr numeric(15,2) not null default 0,
  may numeric(15,2) not null default 0,
  jun numeric(15,2) not null default 0,
  jul numeric(15,2) not null default 0,
  aug numeric(15,2) not null default 0,
  sep numeric(15,2) not null default 0,
  oct numeric(15,2) not null default 0,
  nov numeric(15,2) not null default 0,
  dec numeric(15,2) not null default 0,
  fy_to_date numeric(15,2) not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint fss_order_book_engineering_client_name_key unique (client_name)
);

create table if not exists fss.fss_order_book_sales_bd (
  id uuid primary key default gen_random_uuid(),
  client_name text not null,
  jan numeric(15,2) not null default 0,
  feb numeric(15,2) not null default 0,
  mar numeric(15,2) not null default 0,
  apr numeric(15,2) not null default 0,
  may numeric(15,2) not null default 0,
  jun numeric(15,2) not null default 0,
  jul numeric(15,2) not null default 0,
  aug numeric(15,2) not null default 0,
  sep numeric(15,2) not null default 0,
  oct numeric(15,2) not null default 0,
  nov numeric(15,2) not null default 0,
  dec numeric(15,2) not null default 0,
  fy_to_date numeric(15,2) not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint fss_order_book_sales_bd_client_name_key unique (client_name)
);

create table if not exists fss.fss_order_book_operations_admin (
  id uuid primary key default gen_random_uuid(),
  client_name text not null,
  jan numeric(15,2) not null default 0,
  feb numeric(15,2) not null default 0,
  mar numeric(15,2) not null default 0,
  apr numeric(15,2) not null default 0,
  may numeric(15,2) not null default 0,
  jun numeric(15,2) not null default 0,
  jul numeric(15,2) not null default 0,
  aug numeric(15,2) not null default 0,
  sep numeric(15,2) not null default 0,
  oct numeric(15,2) not null default 0,
  nov numeric(15,2) not null default 0,
  dec numeric(15,2) not null default 0,
  fy_to_date numeric(15,2) not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint fss_order_book_operations_admin_client_name_key unique (client_name)
);

create table if not exists fss.fss_order_book_hr (
  id uuid primary key default gen_random_uuid(),
  client_name text not null,
  jan numeric(15,2) not null default 0,
  feb numeric(15,2) not null default 0,
  mar numeric(15,2) not null default 0,
  apr numeric(15,2) not null default 0,
  may numeric(15,2) not null default 0,
  jun numeric(15,2) not null default 0,
  jul numeric(15,2) not null default 0,
  aug numeric(15,2) not null default 0,
  sep numeric(15,2) not null default 0,
  oct numeric(15,2) not null default 0,
  nov numeric(15,2) not null default 0,
  dec numeric(15,2) not null default 0,
  fy_to_date numeric(15,2) not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint fss_order_book_hr_client_name_key unique (client_name)
);

create table if not exists fss.fss_order_book_finance (
  id uuid primary key default gen_random_uuid(),
  client_name text not null,
  jan numeric(15,2) not null default 0,
  feb numeric(15,2) not null default 0,
  mar numeric(15,2) not null default 0,
  apr numeric(15,2) not null default 0,
  may numeric(15,2) not null default 0,
  jun numeric(15,2) not null default 0,
  jul numeric(15,2) not null default 0,
  aug numeric(15,2) not null default 0,
  sep numeric(15,2) not null default 0,
  oct numeric(15,2) not null default 0,
  nov numeric(15,2) not null default 0,
  dec numeric(15,2) not null default 0,
  fy_to_date numeric(15,2) not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint fss_order_book_finance_client_name_key unique (client_name)
);

create table if not exists fss.fss_order_book_management (
  id uuid primary key default gen_random_uuid(),
  client_name text not null,
  jan numeric(15,2) not null default 0,
  feb numeric(15,2) not null default 0,
  mar numeric(15,2) not null default 0,
  apr numeric(15,2) not null default 0,
  may numeric(15,2) not null default 0,
  jun numeric(15,2) not null default 0,
  jul numeric(15,2) not null default 0,
  aug numeric(15,2) not null default 0,
  sep numeric(15,2) not null default 0,
  oct numeric(15,2) not null default 0,
  nov numeric(15,2) not null default 0,
  dec numeric(15,2) not null default 0,
  fy_to_date numeric(15,2) not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint fss_order_book_management_client_name_key unique (client_name)
);

create table if not exists fss.fss_order_book_unallocated (
  id uuid primary key default gen_random_uuid(),
  client_name text not null,
  jan numeric(15,2) not null default 0,
  feb numeric(15,2) not null default 0,
  mar numeric(15,2) not null default 0,
  apr numeric(15,2) not null default 0,
  may numeric(15,2) not null default 0,
  jun numeric(15,2) not null default 0,
  jul numeric(15,2) not null default 0,
  aug numeric(15,2) not null default 0,
  sep numeric(15,2) not null default 0,
  oct numeric(15,2) not null default 0,
  nov numeric(15,2) not null default 0,
  dec numeric(15,2) not null default 0,
  fy_to_date numeric(15,2) not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint fss_order_book_unallocated_client_name_key unique (client_name)
);

create or replace function public.fss_refresh_order_books()
returns void
language plpgsql
security definer
set search_path = pg_catalog, fss
as $function$
declare
  v_department record;
begin
  for v_department in
    select * from (values
      ('fss_order_book_design', 'Design'),
      ('fss_order_book_engineering', 'Engineering'),
      ('fss_order_book_sales_bd', 'Sales & BD'),
      ('fss_order_book_operations_admin', 'Operations / Admin'),
      ('fss_order_book_hr', 'HR'),
      ('fss_order_book_finance', 'Finance'),
      ('fss_order_book_management', 'Management'),
      ('fss_order_book_unallocated', 'Unallocated')
    ) as departments(table_name, department_name)
  loop
    execute format('truncate table fss.%I', v_department.table_name);
    execute format($sql$
      insert into fss.%1$I (
        client_name, jan, feb, mar, apr, may, jun,
        jul, aug, sep, oct, nov, dec, fy_to_date
      )
      select
        po.client_name,
        sum(case when extract(month from po.order_date) = 1 then dept.amount else 0 end),
        sum(case when extract(month from po.order_date) = 2 then dept.amount else 0 end),
        sum(case when extract(month from po.order_date) = 3 then dept.amount else 0 end),
        sum(case when extract(month from po.order_date) = 4 then dept.amount else 0 end),
        sum(case when extract(month from po.order_date) = 5 then dept.amount else 0 end),
        sum(case when extract(month from po.order_date) = 6 then dept.amount else 0 end),
        sum(case when extract(month from po.order_date) = 7 then dept.amount else 0 end),
        sum(case when extract(month from po.order_date) = 8 then dept.amount else 0 end),
        sum(case when extract(month from po.order_date) = 9 then dept.amount else 0 end),
        sum(case when extract(month from po.order_date) = 10 then dept.amount else 0 end),
        sum(case when extract(month from po.order_date) = 11 then dept.amount else 0 end),
        sum(case when extract(month from po.order_date) = 12 then dept.amount else 0 end),
        sum(dept.amount)
      from fss.fss_table_order_po po
      join fss.fss_table_order_departments dept
        on dept.order_po_id = po.id
      where lower(btrim(po.status)) <> 'cancelled'
        and lower(btrim(dept.department_name)) = lower(btrim(%2$L))
      group by po.client_name
      order by po.client_name
    $sql$, v_department.table_name, v_department.department_name);
  end loop;
end;
$function$;

create or replace function public.fss_sync_order_books(p_rows jsonb)
returns void
language plpgsql
security definer
set search_path = pg_catalog, fss
as $function$
declare
  v_department record;
begin
  if jsonb_typeof(p_rows) is distinct from 'array' then
    raise exception 'Order-book rows must be a JSON array';
  end if;

  for v_department in
    select * from (values
      ('fss_order_book_design', 'Design'),
      ('fss_order_book_engineering', 'Engineering'),
      ('fss_order_book_sales_bd', 'Sales & BD'),
      ('fss_order_book_operations_admin', 'Operations / Admin'),
      ('fss_order_book_hr', 'HR'),
      ('fss_order_book_finance', 'Finance'),
      ('fss_order_book_management', 'Management'),
      ('fss_order_book_unallocated', 'Unallocated')
    ) as departments(table_name, department_name)
  loop
    execute format('truncate table fss.%I', v_department.table_name);
    execute format($sql$
      insert into fss.%1$I (
        client_name, jan, feb, mar, apr, may, jun,
        jul, aug, sep, oct, nov, dec, fy_to_date
      )
      select
        btrim(row ->> 'client_name'),
        greatest(0, coalesce((row ->> 'jan')::numeric, 0)),
        greatest(0, coalesce((row ->> 'feb')::numeric, 0)),
        greatest(0, coalesce((row ->> 'mar')::numeric, 0)),
        greatest(0, coalesce((row ->> 'apr')::numeric, 0)),
        greatest(0, coalesce((row ->> 'may')::numeric, 0)),
        greatest(0, coalesce((row ->> 'jun')::numeric, 0)),
        greatest(0, coalesce((row ->> 'jul')::numeric, 0)),
        greatest(0, coalesce((row ->> 'aug')::numeric, 0)),
        greatest(0, coalesce((row ->> 'sep')::numeric, 0)),
        greatest(0, coalesce((row ->> 'oct')::numeric, 0)),
        greatest(0, coalesce((row ->> 'nov')::numeric, 0)),
        greatest(0, coalesce((row ->> 'dec')::numeric, 0)),
        greatest(0, coalesce((row ->> 'fy_to_date')::numeric, 0))
      from jsonb_array_elements($1) row
      where lower(btrim(row ->> 'department_name')) = lower(btrim(%2$L))
        and nullif(btrim(row ->> 'client_name'), '') is not null
    $sql$, v_department.table_name, v_department.department_name)
    using p_rows;
  end loop;
end;
$function$;

create or replace function public.fss_save_order_bundle(p_order jsonb)
returns jsonb
language plpgsql
security definer
set search_path = pg_catalog, fss
as $function$
declare
  v_id uuid;
  v_po_number text;
  v_order_date date;
  v_client_name text;
  v_project_name text;
  v_department jsonb;
  v_term jsonb;
  v_details jsonb;
begin
  v_po_number := nullif(btrim(p_order ->> 'po_number'), '');
  v_order_date := nullif(p_order ->> 'order_date', '')::date;
  v_client_name := coalesce(nullif(btrim(p_order ->> 'client_name'), ''), 'Client');
  v_project_name := coalesce(nullif(btrim(p_order ->> 'project_name'), ''), 'Project');

  if v_po_number is null then
    raise exception 'PO / Order number is required';
  end if;
  if v_order_date is null then
    raise exception 'Order date is required';
  end if;

  insert into fss.fss_table_order_po (
    id, po_number, order_date, order_type, status, client_id, client_name,
    project_id, project_name, updated_at
  )
  values (
    case
      when nullif(p_order ->> 'id', '') is null then gen_random_uuid()
      else (p_order ->> 'id')::uuid
    end,
    v_po_number,
    v_order_date,
    nullif(p_order ->> 'order_type', ''),
    coalesce(nullif(p_order ->> 'status', ''), 'active'),
    nullif(p_order ->> 'client_id', '')::uuid,
    v_client_name,
    nullif(p_order ->> 'project_id', '')::uuid,
    v_project_name,
    now()
  )
  on conflict (po_number) do update set
    order_date = excluded.order_date,
    order_type = excluded.order_type,
    status = excluded.status,
    client_id = excluded.client_id,
    client_name = excluded.client_name,
    project_id = excluded.project_id,
    project_name = excluded.project_name,
    updated_at = now()
  returning id into v_id;

  delete from fss.fss_table_order_departments where order_po_id = v_id;

  for v_department in select * from jsonb_array_elements(coalesce(p_order -> 'departments', '[]'::jsonb))
  loop
    insert into fss.fss_table_order_departments (
      order_po_id, po_number, client_name, department_id, department_name,
      amount, percentage, order_value_pre_gst, gst_rate, gst_type,
      order_total_incl_gst, updated_at
    )
    values (
      v_id,
      v_po_number,
      v_client_name,
      nullif(v_department ->> 'department_id', ''),
      coalesce(nullif(btrim(v_department ->> 'department_name'), ''), 'Operations / Admin'),
      greatest(0, coalesce((v_department ->> 'amount')::numeric, 0)),
      greatest(0, least(100, coalesce((v_department ->> 'percentage')::numeric, 0))),
      greatest(0, coalesce((v_department ->> 'order_value_pre_gst')::numeric, 0)),
      greatest(0, coalesce((v_department ->> 'gst_rate')::numeric, 0)),
      coalesce(nullif(v_department ->> 'gst_type', ''), 'CGST + SGST'),
      greatest(0, coalesce((v_department ->> 'order_total_incl_gst')::numeric, 0)),
      now()
    );
  end loop;

  delete from fss.fss_table_order_payment_terms where order_po_id = v_id;

  for v_term in select * from jsonb_array_elements(coalesce(p_order -> 'payment_terms', '[]'::jsonb))
  loop
    insert into fss.fss_table_order_payment_terms (
      order_po_id, po_number, client_name, milestone_name, milestone_amount,
      percentage, sequence_number, is_balance, updated_at
    )
    values (
      v_id,
      v_po_number,
      v_client_name,
      coalesce(nullif(btrim(v_term ->> 'milestone_name'), ''), 'Milestone'),
      greatest(0, coalesce((v_term ->> 'milestone_amount')::numeric, 0)),
      greatest(0, least(100, coalesce((v_term ->> 'percentage')::numeric, 0))),
      greatest(1, coalesce((v_term ->> 'sequence_number')::integer, 1)),
      coalesce((v_term ->> 'is_balance')::boolean, false),
      now()
    );
  end loop;

  v_details := coalesce(p_order -> 'details', '{}'::jsonb);
  insert into fss.fss_table_order_details (
    order_po_id, po_number, client_name, scope, expected_completion,
    client_contact, notes, document_name, document_path, document_url, updated_at
  )
  values (
    v_id,
    v_po_number,
    v_client_name,
    nullif(v_details ->> 'scope', ''),
    nullif(v_details ->> 'expected_completion', '')::date,
    nullif(v_details ->> 'client_contact', ''),
    nullif(v_details ->> 'notes', ''),
    nullif(v_details ->> 'document_name', ''),
    nullif(v_details ->> 'document_path', ''),
    nullif(v_details ->> 'document_url', ''),
    now()
  )
  on conflict (order_po_id) do update set
    po_number = excluded.po_number,
    client_name = excluded.client_name,
    scope = excluded.scope,
    expected_completion = excluded.expected_completion,
    client_contact = excluded.client_contact,
    notes = excluded.notes,
    document_name = excluded.document_name,
    document_path = excluded.document_path,
    document_url = excluded.document_url,
    updated_at = now();

  perform public.fss_refresh_order_books();

  return (
    select jsonb_build_object(
      'id', po.id,
      'po_number', po.po_number,
      'order_date', po.order_date,
      'order_type', po.order_type,
      'status', po.status,
      'client_id', po.client_id,
      'client_name', po.client_name,
      'project_id', po.project_id,
      'project_name', po.project_name,
      'created_at', po.created_at,
      'updated_at', po.updated_at,
      'fss_table_order_departments', coalesce((
        select jsonb_agg(dept order by dept.id)
        from fss.fss_table_order_departments dept
        where dept.order_po_id = po.id
      ), '[]'::jsonb),
      'fss_table_order_payment_terms', coalesce((
        select jsonb_agg(term order by term.sequence_number)
        from fss.fss_table_order_payment_terms term
        where term.order_po_id = po.id
      ), '[]'::jsonb),
      'fss_table_order_details', coalesce((
        select jsonb_agg(detail)
        from fss.fss_table_order_details detail
        where detail.order_po_id = po.id
      ), '[]'::jsonb)
    )
    from fss.fss_table_order_po po
    where po.id = v_id
  );
end;
$function$;

create or replace function public.fss_delete_order(
  p_order_id uuid default null,
  p_po_number text default null
)
returns boolean
language plpgsql
security definer
set search_path = pg_catalog, fss
as $function$
declare
  v_deleted boolean;
begin
  if p_order_id is null and nullif(btrim(coalesce(p_po_number, '')), '') is null then
    raise exception 'Order id or PO number is required';
  end if;

  delete from fss.fss_table_order_po
  where (p_order_id is not null and id = p_order_id)
     or (p_order_id is null and po_number = btrim(p_po_number))
  returning true into v_deleted;

  perform public.fss_refresh_order_books();

  return coalesce(v_deleted, false);
end;
$function$;

create or replace function public.fss_delete_orders_not_in(p_po_numbers text[])
returns integer
language plpgsql
security definer
set search_path = pg_catalog, fss
as $function$
declare
  v_deleted integer;
begin
  delete from fss.fss_table_order_po
  where not (po_number = any(coalesce(p_po_numbers, array[]::text[])))
    and not exists (
      select 1
      from fss.proforma_invoices pi
      where pi.order_po_id = fss.fss_table_order_po.id
    );

  get diagnostics v_deleted = row_count;
  perform public.fss_refresh_order_books();
  return v_deleted;
end;
$function$;

revoke all on function public.fss_refresh_order_books() from public;
revoke all on function public.fss_sync_order_books(jsonb) from public;
revoke all on function public.fss_delete_orders_not_in(text[]) from public;
grant execute on function public.fss_refresh_order_books() to anon, authenticated;
grant execute on function public.fss_sync_order_books(jsonb) to anon, authenticated;
grant execute on function public.fss_delete_orders_not_in(text[]) to anon, authenticated;

revoke all on all tables in schema fss from anon, authenticated;
revoke all on all sequences in schema fss from anon, authenticated;

select public.fss_refresh_order_books();

notify pgrst, 'reload schema';

commit;
