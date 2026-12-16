BEGIN;

ALTER TABLE fss.fss_table_transactions
  ADD COLUMN IF NOT EXISTS attachments jsonb NOT NULL DEFAULT '[]'::jsonb;

COMMIT;
