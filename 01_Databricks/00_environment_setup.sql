-- Instacart retail lakehouse: Unity Catalog prerequisites.
-- Run with sufficient Unity Catalog privileges and managed storage configured.
-- Existing catalogs, schemas, volumes and tables are left intact.

CREATE CATALOG IF NOT EXISTS retail_dev;

CREATE SCHEMA IF NOT EXISTS retail_dev.landing;
CREATE SCHEMA IF NOT EXISTS retail_dev.bronze;
CREATE SCHEMA IF NOT EXISTS retail_dev.silver;
CREATE SCHEMA IF NOT EXISTS retail_dev.gold;
CREATE SCHEMA IF NOT EXISTS retail_dev.ops;

-- dbt development and production targets.
CREATE SCHEMA IF NOT EXISTS retail_dev.dbt_dev;
CREATE SCHEMA IF NOT EXISTS retail_dev.dbt_prod;

-- The ingestion notebook expects archive.zip in the raw volume.
CREATE VOLUME IF NOT EXISTS retail_dev.landing.raw;

-- Checkpoints are used by the Structured Streaming lab.
CREATE VOLUME IF NOT EXISTS retail_dev.ops.streaming_checkpoints;

-- Verify prerequisites.
SHOW SCHEMAS IN retail_dev;
SHOW VOLUMES IN retail_dev.landing;
SHOW VOLUMES IN retail_dev.ops;

-- Before notebook 01, upload the original dataset as archive.zip to:
-- /Volumes/retail_dev/landing/raw/archive.zip
-- No credential grants or source dataset writes are performed here.
