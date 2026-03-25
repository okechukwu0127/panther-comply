-- Create a sequence for Framework IDs
CREATE SEQUENCE IF NOT EXISTS framework_id_seq;

-- Set default to prefixed, zero-padded ID (FW-01, FW-02, ...)
ALTER TABLE "Framework"
  ALTER COLUMN "id" SET DEFAULT concat('FW-', lpad(nextval('framework_id_seq')::text, 2, '0'));
