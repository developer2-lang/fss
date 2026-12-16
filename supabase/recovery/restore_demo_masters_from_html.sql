-- Restore demo departments, accounts, clients, other parties, and projects from
-- iuova-cashflow (7).html. The source explicitly labels these as fictional
-- test data; the bank opening balances and project values are not verified
-- business records.
-- Safe to rerun: existing rows with matching names/codes are left unchanged.

BEGIN;

CREATE TEMP TABLE master_restore_departments (
  department_name text NOT NULL,
  manager text
) ON COMMIT DROP;

INSERT INTO pg_temp.master_restore_departments VALUES
  ('Design', 'Priya Nair'),
  ('Engineering', 'Vikram Shah'),
  ('Sales & BD', 'Aditya Bhosale'),
  ('Operations / Admin', 'Meera Desai'),
  ('HR', 'Ritu Saxena'),
  ('Finance', 'Sanjay Patil'),
  ('Management', NULL),
  ('Unallocated', NULL);

INSERT INTO fss.fss_departments (department_name, manager, manager_email)
SELECT seed.department_name, seed.manager, NULL
FROM pg_temp.master_restore_departments AS seed
WHERE NOT EXISTS (
  SELECT 1
  FROM fss.fss_departments AS existing
  WHERE lower(trim(existing.department_name)) = lower(trim(seed.department_name))
);

CREATE TEMP TABLE master_restore_accounts (
  account_name text NOT NULL,
  account_type text NOT NULL,
  account_number_masked text,
  opening_balance numeric(15, 2) NOT NULL
) ON COMMIT DROP;

INSERT INTO pg_temp.master_restore_accounts VALUES
  ('HDFC Bank – Current', 'Bank', '••4521', 2850000),
  ('ICICI Bank – Current', 'Bank', '••7783', 640000),
  ('HDFC Fixed Deposit', 'Fixed deposit', 'FD ••0912', 2500000),
  ('Petty Cash', 'Cash', NULL, 35000);

INSERT INTO fss.fss_bank_accounts (
  account_name,
  account_type,
  account_number_masked,
  opening_balance,
  opening_balance_date
)
SELECT
  seed.account_name,
  seed.account_type,
  seed.account_number_masked,
  seed.opening_balance,
  DATE '2025-04-01'
FROM pg_temp.master_restore_accounts AS seed
WHERE NOT EXISTS (
  SELECT 1
  FROM fss.fss_bank_accounts AS existing
  WHERE lower(trim(existing.account_name)) = lower(trim(seed.account_name))
);

CREATE TEMP TABLE master_restore_clients (
  client_name text NOT NULL,
  gstin text,
  default_gst_type text NOT NULL,
  source_order integer NOT NULL
) ON COMMIT DROP;

INSERT INTO pg_temp.master_restore_clients VALUES
  ('Northwind Appliances Ltd', '27AAACN4821K1Z2', 'CGST + SGST', 1),
  ('Veloce Electricals Pvt Ltd', '24AABCV7712P1Z8', 'IGST', 2),
  ('Arcadia Home Products Ltd', '29AAFCA3390M1Z1', 'IGST', 3),
  ('Meridian Switchgear Ltd', '27AADCM5561Q1Z6', 'CGST + SGST', 4),
  ('Solace Consumer Durables Ltd', '07AAGCS2208H1Z3', 'IGST', 5),
  ('Kestrel Mobility Pvt Ltd', '27AAHCK9034D1Z9', 'CGST + SGST', 6),
  ('Zephyr Lighting Co.', '33AAJFZ6617B1Z4', 'IGST', 7),
  ('Brightline Studio Inc.', NULL, 'none', 8);

INSERT INTO fss.fss_client (
  client_name,
  gstin,
  default_gst_type,
  status,
  created_at
)
SELECT
  seed.client_name,
  seed.gstin,
  seed.default_gst_type,
  'Active',
  TIMESTAMPTZ '2025-04-01 09:00:00+00'
    + ((9 - seed.source_order) * INTERVAL '1 millisecond')
FROM pg_temp.master_restore_clients AS seed
WHERE NOT EXISTS (
  SELECT 1
  FROM fss.fss_client AS existing
  WHERE lower(trim(existing.client_name)) = lower(trim(seed.client_name))
);

CREATE TEMP TABLE master_restore_other_parties (
  name text NOT NULL,
  gstin text,
  default_gst_type text NOT NULL
) ON COMMIT DROP;

INSERT INTO pg_temp.master_restore_other_parties VALUES
  ('GST Department (Govt.)', NULL, 'No GST'),
  ('Income Tax Department', NULL, 'No GST'),
  ('Maharashtra Profession Tax', NULL, 'No GST'),
  ('HDFC Bank', '27AAACH2702H1ZX', 'Regular GST'),
  ('Owner – Capital Account', NULL, 'No GST');

INSERT INTO fss.fss_other_parties (
  name,
  gstin,
  default_gst_type,
  emails,
  phone,
  is_active
)
SELECT
  seed.name,
  seed.gstin,
  seed.default_gst_type,
  NULL,
  NULL,
  true
FROM pg_temp.master_restore_other_parties AS seed
WHERE NOT EXISTS (
  SELECT 1
  FROM fss.fss_other_parties AS existing
  WHERE lower(trim(existing.name)) = lower(trim(seed.name))
);

CREATE TEMP TABLE master_restore_projects (
  project_code text NOT NULL,
  project_name text NOT NULL,
  client_name text NOT NULL,
  department_name text NOT NULL,
  contract_value numeric(15, 2) NOT NULL,
  start_date date NOT NULL,
  completion_milestone date
) ON COMMIT DROP;

INSERT INTO pg_temp.master_restore_projects VALUES
  ('IU-2501', 'Air Cooler Redesign', 'Northwind Appliances Ltd', 'Design', 3200000, DATE '2025-03-28', DATE '2025-08-05'),
  ('IU-2502', 'Smart Switch Range', 'Veloce Electricals Pvt Ltd', 'Engineering', 4100000, DATE '2025-04-21', DATE '2025-10-15'),
  ('IU-2503', 'MCB Enclosure Engineering', 'Meridian Switchgear Ltd', 'Engineering', 2600000, DATE '2025-05-12', DATE '2025-08-28'),
  ('IU-2504', 'Kitchen Appliance CMF Study', 'Arcadia Home Products Ltd', 'Design', 1100000, DATE '2025-06-17', DATE '2025-08-20'),
  ('IU-2505', 'Ceiling Fan Platform', 'Solace Consumer Durables Ltd', 'Design', 4800000, DATE '2025-07-24', DATE '2026-02-12'),
  ('IU-2506', 'E-Scooter Charger Housing', 'Kestrel Mobility Pvt Ltd', 'Engineering', 3600000, DATE '2025-08-15', DATE '2026-03-10'),
  ('IU-2507', 'Outdoor Luminaire Family', 'Zephyr Lighting Co.', 'Design', 2100000, DATE '2025-09-29', DATE '2026-01-14'),
  ('IU-2508', 'Water Purifier Gen 2', 'Northwind Appliances Ltd', 'Engineering', 5500000, DATE '2025-11-04', DATE '2026-05-20'),
  ('IU-2509', 'Home Automation Hub', 'Veloce Electricals Pvt Ltd', 'Design', 3000000, DATE '2025-12-18', DATE '2026-07-07'),
  ('IU-2510', 'Distribution Board Range', 'Meridian Switchgear Ltd', 'Engineering', 4500000, DATE '2026-02-25', DATE '2026-09-22'),
  ('IU-2601', 'BLDC Fan Controller Enclosure', 'Solace Consumer Durables Ltd', 'Engineering', 3100000, DATE '2026-04-01', DATE '2026-07-28'),
  ('IU-2602', 'Mixer Grinder Redesign', 'Arcadia Home Products Ltd', 'Design', 3800000, DATE '2026-04-23', DATE '2026-11-18'),
  ('IU-2603', 'Smart Street Light', 'Zephyr Lighting Co.', 'Engineering', 3300000, DATE '2026-06-03', DATE '2026-12-15'),
  ('IU-2604', 'Charging Dock UX Study', 'Kestrel Mobility Pvt Ltd', 'Design', 1400000, DATE '2026-08-05', DATE '2026-10-07'),
  ('RET-NW', 'Northwind design retainer', 'Northwind Appliances Ltd', 'Design', 0, DATE '2025-03-20', NULL),
  ('RET-VL', 'Veloce engineering retainer', 'Veloce Electricals Pvt Ltd', 'Engineering', 0, DATE '2025-09-20', NULL),
  ('IU-25C1', 'Design audit workshop', 'Zephyr Lighting Co.', 'Design', 0, DATE '2025-08-25', NULL),
  ('IU-25C2', 'DFM review – switchgear range', 'Meridian Switchgear Ltd', 'Engineering', 0, DATE '2026-01-12', NULL),
  ('IU-26C1', 'Brand-to-product language workshop', 'Solace Consumer Durables Ltd', 'Design', 0, DATE '2026-07-10', NULL),
  ('IU-2605', 'Smart Kettle CMF & Form', 'Northwind Appliances Ltd', 'Design', 0, DATE '2026-07-08', NULL),
  ('IU-2606', 'Busbar Trunking Enclosure', 'Meridian Switchgear Ltd', 'Engineering', 0, DATE '2026-08-25', NULL),
  ('IU-2607', 'IoT Sensor Housing', 'Veloce Electricals Pvt Ltd', 'Engineering', 0, DATE '2026-10-03', NULL),
  ('IU-2609', 'Espresso Machine CMF (US)', 'Brightline Studio Inc.', 'Design', 0, DATE '2026-06-10', NULL);

DO $$
DECLARE
  missing_client_count integer;
  missing_department_count integer;
BEGIN
  SELECT count(*) INTO missing_client_count
  FROM pg_temp.master_restore_clients AS seed
  WHERE NOT EXISTS (
    SELECT 1
    FROM fss.fss_client AS client
    WHERE lower(trim(client.client_name)) = lower(trim(seed.client_name))
  );
  IF missing_client_count > 0 THEN
    RAISE EXCEPTION 'Demo master restore stopped: % source clients are missing.', missing_client_count;
  END IF;

  SELECT count(*) INTO missing_department_count
  FROM pg_temp.master_restore_projects AS seed
  WHERE NOT EXISTS (
    SELECT 1
    FROM fss.fss_departments AS department
    WHERE lower(trim(department.department_name)) = lower(trim(seed.department_name))
  );
  IF missing_department_count > 0 THEN
    RAISE EXCEPTION 'Demo master restore stopped: % project departments are missing.', missing_department_count;
  END IF;
END $$;

WITH client_order AS (
  SELECT
    id,
    client_name,
    row_number() OVER (ORDER BY created_at DESC, id) AS client_position
  FROM fss.fss_client
),
resolved_projects AS (
  SELECT
    seed.*,
    client_order.client_position,
    CASE
      WHEN seed.completion_milestone IS NOT NULL
        AND seed.completion_milestone < current_date
      THEN 'Completed'
      ELSE 'Active'
    END AS project_status
  FROM pg_temp.master_restore_projects AS seed
  JOIN client_order
    ON lower(trim(client_order.client_name)) = lower(trim(seed.client_name))
)
INSERT INTO fss.fss_projects (
  project_code,
  project_name,
  client_id,
  department,
  contract_value,
  start_date,
  status,
  updated_at
)
SELECT
  seed.project_code,
  seed.project_name,
  seed.client_position,
  seed.department_name,
  seed.contract_value,
  seed.start_date,
  seed.project_status,
  now()
FROM resolved_projects AS seed
WHERE NOT EXISTS (
  SELECT 1
  FROM fss.fss_projects AS existing
  WHERE lower(trim(existing.project_code)) = lower(trim(seed.project_code))
);

DO $$
DECLARE
  missing_project_count integer;
BEGIN
  SELECT count(*) INTO missing_project_count
  FROM pg_temp.master_restore_projects AS seed
  WHERE NOT EXISTS (
    SELECT 1
    FROM fss.fss_projects AS project
    WHERE lower(trim(project.project_code)) = lower(trim(seed.project_code))
  );
  IF missing_project_count > 0 THEN
    RAISE EXCEPTION 'Demo master restore incomplete: % of the 23 source projects are missing.', missing_project_count;
  END IF;
END $$;

SELECT
  (SELECT count(*) FROM fss.fss_departments department
   JOIN pg_temp.master_restore_departments seed
     ON lower(trim(department.department_name)) = lower(trim(seed.department_name))) AS source_departments,
  (SELECT count(*) FROM fss.fss_bank_accounts account
   JOIN pg_temp.master_restore_accounts seed
     ON lower(trim(account.account_name)) = lower(trim(seed.account_name))) AS source_accounts,
  (SELECT count(*) FROM fss.fss_client client
   JOIN pg_temp.master_restore_clients seed
     ON lower(trim(client.client_name)) = lower(trim(seed.client_name))) AS source_clients,
  (SELECT count(*) FROM fss.fss_other_parties AS restored_other
   JOIN pg_temp.master_restore_other_parties AS source_other
     ON lower(trim(restored_other.name)) = lower(trim(source_other.name))) AS source_other_parties,
  (SELECT count(*) FROM fss.fss_projects project
   JOIN pg_temp.master_restore_projects seed
     ON lower(trim(project.project_code)) = lower(trim(seed.project_code))) AS source_projects;

COMMIT;
