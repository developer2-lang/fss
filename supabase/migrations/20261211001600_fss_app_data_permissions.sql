begin;

grant usage on schema fss to anon, authenticated, service_role;

do $$
declare
  relation_name text;
  relation_oid oid;
  relation_kind "char";
  sequence_name text;
  read_only_relations text[] := array[
    'fss_audit_log',
    'fss_cash_inflow',
    'fss_category_input_gst_on_bills',
    'fss_category_linked_to',
    'fss_category_nature',
    'fss_category_summary_bucket',
    'fss_category_tds_section',
    'fss_outflow_oc_people_report',
    'fss_type'
  ];
  app_relations text[] := array[
    'fss_account_credit_debit_summary',
    'fss_audit_log',
    'fss_bank_accounts',
    'fss_by_account_credited_debited',
    'fss_by_account_transfer',
    'fss_cash_flow_statement',
    'fss_cash_inflow',
    'fss_cash_outflow',
    'fss_categories',
    'fss_category_group',
    'fss_category_input_gst_on_bills',
    'fss_category_linked_to',
    'fss_category_nature',
    'fss_category_summary_bucket',
    'fss_category_tds_section',
    'fss_client',
    'fss_client_people',
    'fss_departments',
    'fss_employe',
    'fss_financing',
    'fss_form_client_payment',
    'fss_form_other_expense',
    'fss_form_other_income',
    'fss_form_pay_an_employee',
    'fss_form_tax_statutory',
    'fss_income',
    'fss_operation_receipts',
    'fss_other_parties',
    'fss_outflow_capex',
    'fss_outflow_capex_2',
    'fss_outflow_financing_and_owner',
    'fss_outflow_oc_office_fixed',
    'fss_outflow_oc_office_variable',
    'fss_outflow_oc_people',
    'fss_outflow_oc_people_report',
    'fss_outflow_oc_professional_admin',
    'fss_outflow_project_cost',
    'fss_outflow_project_cost_2',
    'fss_outflow_tax_statutory',
    'fss_outflow_travel',
    'fss_projects',
    'fss_table_order_departments',
    'fss_table_order_details',
    'fss_table_order_payment_terms',
    'fss_table_order_po',
    'fss_table_transactions',
    'fss_transactions',
    'fss_type',
    'fss_vendor',
    'fss_vendor_people',
    'proforma_invoices'
  ];
begin
  foreach relation_name in array app_relations loop
    select c.oid, c.relkind
      into relation_oid, relation_kind
      from pg_class c
      join pg_namespace n on n.oid = c.relnamespace
      where n.nspname = 'fss'
        and c.relname = relation_name;

    if relation_kind is null then
      continue;
    end if;

    if relation_name = any(read_only_relations) or relation_kind in ('v', 'm', 'f') then
      execute format(
        'grant select on table fss.%I to anon, authenticated, service_role',
        relation_name
      );
    else
      execute format(
        'grant select, insert, update, delete on table fss.%I to anon, authenticated, service_role',
        relation_name
      );

      for sequence_name in
        select format('%I.%I', sequence_schema.nspname, sequence_relation.relname)
          from pg_class sequence_relation
          join pg_namespace sequence_schema on sequence_schema.oid = sequence_relation.relnamespace
          join pg_depend dependency on dependency.objid = sequence_relation.oid
          where sequence_relation.relkind = 'S'
            and dependency.classid = 'pg_class'::regclass
            and dependency.refclassid = 'pg_class'::regclass
            and dependency.refobjid = relation_oid
            and dependency.deptype in ('a', 'i')
      loop
        execute format(
          'grant usage, select on sequence %s to anon, authenticated, service_role',
          sequence_name
        );
      end loop;
    end if;
  end loop;
end
$$;

notify pgrst, 'reload schema';

commit;
