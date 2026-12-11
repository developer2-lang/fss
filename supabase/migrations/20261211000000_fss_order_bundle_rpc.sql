begin;

create schema if not exists fss;

create table if not exists fss.fss_table_order_po (
  id uuid primary key default gen_random_uuid(),
  po_number text not null,
  order_date date not null,
  order_type text,
  status text not null default 'active',
  client_id text,
  client_name text not null,
  project_id text,
  project_name text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint fss_table_order_po_po_number_key unique (po_number)
);

create table if not exists fss.fss_table_order_departments (
  id uuid primary key default gen_random_uuid(),
  order_po_id uuid not null references fss.fss_table_order_po(id) on delete cascade,
  po_number text not null,
  client_name text not null,
  department_id text,
  department_name text not null,
  amount numeric(15,2) not null check (amount >= 0),
  percentage numeric(8,4) not null default 0 check (percentage >= 0 and percentage <= 100),
  order_value_pre_gst numeric(15,2) not null default 0,
  gst_rate numeric(8,4) not null default 0,
  gst_type text not null default 'CGST + SGST',
  order_total_incl_gst numeric(15,2) not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists fss.fss_table_order_payment_terms (
  id uuid primary key default gen_random_uuid(),
  order_po_id uuid not null references fss.fss_table_order_po(id) on delete cascade,
  po_number text not null,
  client_name text not null,
  milestone_name text not null,
  milestone_amount numeric(15,2) not null check (milestone_amount >= 0),
  percentage numeric(8,4) not null check (percentage >= 0 and percentage <= 100),
  sequence_number integer not null,
  is_balance boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists fss.fss_table_order_details (
  id uuid primary key default gen_random_uuid(),
  order_po_id uuid not null unique references fss.fss_table_order_po(id) on delete cascade,
  po_number text not null,
  client_name text not null,
  scope text,
  expected_completion date,
  client_contact text,
  notes text,
  document_name text,
  document_path text,
  document_url text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table fss.fss_table_order_po
  add column if not exists order_type text,
  add column if not exists status text not null default 'active',
  add column if not exists created_at timestamptz not null default now(),
  add column if not exists updated_at timestamptz not null default now();

alter table fss.fss_table_order_departments
  add column if not exists department_id text,
  add column if not exists percentage numeric(8,4) not null default 0,
  add column if not exists created_at timestamptz not null default now(),
  add column if not exists updated_at timestamptz not null default now();

alter table fss.fss_table_order_payment_terms
  add column if not exists created_at timestamptz not null default now(),
  add column if not exists updated_at timestamptz not null default now();

alter table fss.fss_table_order_details
  add column if not exists created_at timestamptz not null default now(),
  add column if not exists updated_at timestamptz not null default now();

create unique index if not exists fss_table_order_po_po_number_key
  on fss.fss_table_order_po(po_number);

create index if not exists fss_table_order_departments_order_po_id_idx
  on fss.fss_table_order_departments(order_po_id);

create index if not exists fss_table_order_payment_terms_order_po_id_idx
  on fss.fss_table_order_payment_terms(order_po_id);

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
    id,
    po_number,
    order_date,
    order_type,
    status,
    client_id,
    client_name,
    project_id,
    project_name,
    updated_at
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

  delete from fss.fss_table_order_departments
  where order_po_id = v_id;

  for v_department in select * from jsonb_array_elements(coalesce(p_order -> 'departments', '[]'::jsonb))
  loop
    insert into fss.fss_table_order_departments (
      order_po_id,
      po_number,
      client_name,
      department_id,
      department_name,
      amount,
      percentage,
      order_value_pre_gst,
      gst_rate,
      gst_type,
      order_total_incl_gst,
      updated_at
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

  delete from fss.fss_table_order_payment_terms
  where order_po_id = v_id;

  for v_term in select * from jsonb_array_elements(coalesce(p_order -> 'payment_terms', '[]'::jsonb))
  loop
    insert into fss.fss_table_order_payment_terms (
      order_po_id,
      po_number,
      client_name,
      milestone_name,
      milestone_amount,
      percentage,
      sequence_number,
      is_balance,
      updated_at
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
    order_po_id,
    po_number,
    client_name,
    scope,
    expected_completion,
    client_contact,
    notes,
    document_name,
    document_path,
    document_url,
    updated_at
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

create or replace function public.fss_load_orders()
returns jsonb
language sql
security definer
set search_path = pg_catalog, fss
stable
as $function$
  select coalesce(jsonb_agg(orders order by (orders ->> 'order_date') desc), '[]'::jsonb)
  from (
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
    ) as orders
    from fss.fss_table_order_po po
  ) ordered_orders;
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

  return coalesce(v_deleted, false);
end;
$function$;

revoke all on function public.fss_save_order_bundle(jsonb) from public;
revoke all on function public.fss_load_orders() from public;
revoke all on function public.fss_delete_order(uuid, text) from public;
grant execute on function public.fss_save_order_bundle(jsonb) to anon, authenticated;
grant execute on function public.fss_load_orders() to anon, authenticated;
grant execute on function public.fss_delete_order(uuid, text) to anon, authenticated;

revoke all on all tables in schema fss from anon, authenticated;
revoke all on all sequences in schema fss from anon, authenticated;

notify pgrst, 'reload schema';

commit;
