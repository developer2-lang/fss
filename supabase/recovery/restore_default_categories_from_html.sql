-- Restore the 38 built-in categories from iuova-cashflow (7).html.
-- Safe to rerun: existing category names are left unchanged.
-- Run in Supabase SQL Editor. This does not restore the two extra rows shown
-- in the previous 40-category screenshot or any category-linked cashflow data.

BEGIN;

CREATE TEMP TABLE category_restore_seed (
  category_name text NOT NULL,
  type_name text NOT NULL,
  group_name text NOT NULL,
  linked_to text NOT NULL,
  nature_name text NOT NULL,
  bucket_name text NOT NULL,
  tds_code text,
  sac_code text,
  input_gst_on_bills text NOT NULL
) ON COMMIT DROP;

INSERT INTO pg_temp.category_restore_seed VALUES
  ('Salaries', 'Outflow', 'People', 'Employee', 'Operating', 'Operating costs (outflow)', '192', NULL, 'Claimable (ITC)'),
  ('CEO Fixed Salary', 'Outflow', 'People', 'Employee', 'Operating', 'Operating costs (outflow)', '192', NULL, 'Claimable (ITC)'),
  ('Bonus & Incentives', 'Outflow', 'People', 'Employee', 'Operating', 'Operating costs (outflow)', '192', NULL, 'Claimable (ITC)'),
  ('Staff Welfare', 'Outflow', 'People', 'Vendor', 'Operating', 'Operating costs (outflow)', NULL, NULL, 'Blocked · not claimable'),
  ('Office Rent', 'Outflow', 'Office – Fixed', 'Vendor', 'Operating', 'Operating costs (outflow)', '194I', NULL, 'Claimable (ITC)'),
  ('Electricity', 'Outflow', 'Office – Fixed', 'Vendor', 'Operating', 'Operating costs (outflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Internet & Phone', 'Outflow', 'Office – Fixed', 'Vendor', 'Operating', 'Operating costs (outflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Software Subscriptions', 'Outflow', 'Office – Fixed', 'Vendor', 'Operating', 'Operating costs (outflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Housekeeping & Security', 'Outflow', 'Office – Fixed', 'Vendor', 'Operating', 'Operating costs (outflow)', '194C', NULL, 'Claimable (ITC)'),
  ('Professional Tax', 'Outflow', 'Office – Fixed', 'Other', 'Operating', 'Operating costs (outflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Office Supplies & Pantry', 'Outflow', 'Office – Variable', 'Vendor', 'Operating', 'Operating costs (outflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Printing & Courier', 'Outflow', 'Office – Variable', 'Vendor', 'Operating', 'Operating costs (outflow)', '194C', NULL, 'Claimable (ITC)'),
  ('Repairs & Maintenance', 'Outflow', 'Office – Variable', 'Vendor', 'Operating', 'Operating costs (outflow)', '194C', NULL, 'Claimable (ITC)'),
  ('Travel & Conveyance', 'Outflow', 'Travel', 'Vendor', 'Operating', 'Operating costs (outflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Employee Reimbursements', 'Outflow', 'Travel', 'Employee', 'Operating', 'Operating costs (outflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Freelancers & Consultants', 'Outflow', 'Project Costs', 'Vendor', 'Operating', 'Project costs (outflow)', '194J', NULL, 'Claimable (ITC)'),
  ('Prototyping & Materials', 'Outflow', 'Project Costs', 'Vendor', 'Operating', 'Project costs (outflow)', '194C', NULL, 'Claimable (ITC)'),
  ('Vendor Services (Project)', 'Outflow', 'Project Costs', 'Vendor', 'Operating', 'Project costs (outflow)', '194C', NULL, 'Claimable (ITC)'),
  ('Testing & Certification', 'Outflow', 'Project Costs', 'Vendor', 'Operating', 'Project costs (outflow)', '194J', NULL, 'Claimable (ITC)'),
  ('CA, Audit & Accounting', 'Outflow', 'Professional & Admin', 'Vendor', 'Operating', 'Operating costs (outflow)', '194J', NULL, 'Claimable (ITC)'),
  ('Legal & Compliance', 'Outflow', 'Professional & Admin', 'Vendor', 'Operating', 'Operating costs (outflow)', '194J', NULL, 'Claimable (ITC)'),
  ('Bank Charges', 'Outflow', 'Professional & Admin', 'Other', 'Operating', 'Operating costs (outflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Equipment & Hardware', 'Outflow', 'Capex / Purchases', 'Vendor', 'Capex', 'Capex (outflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Software Licences (Perpetual)', 'Outflow', 'Capex / Purchases', 'Vendor', 'Capex', 'Capex (outflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Furniture & Fit-out', 'Outflow', 'Capex / Purchases', 'Vendor', 'Capex', 'Capex (outflow)', '194C', NULL, 'Claimable (ITC)'),
  ('GST Paid to Govt', 'Outflow', 'Statutory & Tax', 'Other', 'Statutory / Tax', 'Tax & statutory (outflow)', NULL, NULL, 'Claimable (ITC)'),
  ('TDS Deposited', 'Outflow', 'Statutory & Tax', 'Other', 'Statutory / Tax', 'Tax & statutory (outflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Advance Tax', 'Outflow', 'Statutory & Tax', 'Other', 'Statutory / Tax', 'Tax & statutory (outflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Loan EMI', 'Outflow', 'Financing & Owner', 'Other', 'Financing / Owner', 'Financing & owner (outflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Owner Drawings', 'Outflow', 'Financing & Owner', 'Other', 'Financing / Owner', 'Financing & owner (outflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Project Receipts – Design', 'Inflow', 'Operating Receipts', 'Client', 'Operating', 'Operating receipts (inflow)', NULL, '998391', 'Claimable (ITC)'),
  ('Project Receipts – Engineering', 'Inflow', 'Operating Receipts', 'Client', 'Operating', 'Operating receipts (inflow)', NULL, '998333', 'Claimable (ITC)'),
  ('Consulting Fees', 'Inflow', 'Operating Receipts', 'Client', 'Operating', 'Operating receipts (inflow)', NULL, '998393', 'Claimable (ITC)'),
  ('Retainers', 'Inflow', 'Operating Receipts', 'Client', 'Operating', 'Operating receipts (inflow)', NULL, '998391', 'Claimable (ITC)'),
  ('FD / Bank Interest', 'Inflow', 'Other Income', 'Other', 'Operating', 'Other income (inflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Other Income', 'Inflow', 'Other Income', 'Other', 'Operating', 'Other income (inflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Capital Infusion / Funding', 'Inflow', 'Financing', 'Other', 'Financing / Owner', 'Financing (inflow)', NULL, NULL, 'Claimable (ITC)'),
  ('Loan Received', 'Inflow', 'Financing', 'Other', 'Financing / Owner', 'Financing (inflow)', NULL, NULL, 'Claimable (ITC)');

INSERT INTO fss.fss_categories (
  category_name,
  type_id,
  summary_bucket_id,
  group_id,
  linked_to_id,
  nature_id,
  tds_section_id,
  sac_code,
  input_gst_on_bills
)
SELECT
  seed.category_name,
  type_lookup.id,
  bucket_lookup.id,
  group_lookup.id,
  linked_lookup.id,
  nature_lookup.id,
  tds_lookup.id,
  seed.sac_code,
  seed.input_gst_on_bills
FROM pg_temp.category_restore_seed AS seed
JOIN LATERAL (
  SELECT id FROM fss.fss_type
  WHERE lower(trim(name)) = lower(trim(seed.type_name))
  ORDER BY id LIMIT 1
) AS type_lookup ON true
JOIN LATERAL (
  SELECT id FROM fss.fss_category_summary_bucket
  WHERE lower(trim(name)) = lower(trim(seed.bucket_name))
  ORDER BY id LIMIT 1
) AS bucket_lookup ON true
JOIN LATERAL (
  SELECT id FROM fss.fss_category_group
  WHERE lower(trim(name)) = lower(trim(seed.group_name))
  ORDER BY id LIMIT 1
) AS group_lookup ON true
JOIN LATERAL (
  SELECT id FROM fss.fss_category_linked_to
  WHERE lower(trim(name)) = lower(trim(seed.linked_to))
  ORDER BY id LIMIT 1
) AS linked_lookup ON true
JOIN LATERAL (
  SELECT id FROM fss.fss_category_nature
  WHERE lower(trim(name)) = lower(trim(seed.nature_name))
  ORDER BY id LIMIT 1
) AS nature_lookup ON true
LEFT JOIN LATERAL (
  SELECT id FROM fss.fss_category_tds_section
  WHERE seed.tds_code IS NOT NULL AND upper(trim(code)) = upper(trim(seed.tds_code))
  ORDER BY id LIMIT 1
) AS tds_lookup ON true
WHERE NOT EXISTS (
  SELECT 1
  FROM fss.fss_categories AS existing
  WHERE lower(trim(existing.category_name)) = lower(trim(seed.category_name))
);

DO $$
DECLARE
  missing_count integer;
BEGIN
  SELECT count(*) INTO missing_count
  FROM pg_temp.category_restore_seed AS seed
  WHERE NOT EXISTS (
    SELECT 1 FROM fss.fss_categories AS category
    WHERE lower(trim(category.category_name)) = lower(trim(seed.category_name))
  );
  IF missing_count > 0 THEN
    RAISE EXCEPTION 'Category restore incomplete: % of the 38 source categories are still missing. Check lookup tables and roll back this script.', missing_count;
  END IF;
END $$;

SELECT count(*) AS restored_source_categories
FROM fss.fss_categories AS category
JOIN pg_temp.category_restore_seed AS seed
  ON lower(trim(category.category_name)) = lower(trim(seed.category_name));

COMMIT;
