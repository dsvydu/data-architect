-- Synthetic catalog/inventory checks. Adapt to Fabric/Synapse/Snowflake/Databricks catalogs.
-- Tables without owner/description (governance gap report)
SELECT table_schema, table_name, table_type
FROM INFORMATION_SCHEMA.TABLES
WHERE table_schema IN ('bronze','silver','gold')
ORDER BY table_schema, table_name;

-- Column inventory for PII/classification review
SELECT table_schema, table_name, column_name, data_type, is_nullable
FROM INFORMATION_SCHEMA.COLUMNS
WHERE LOWER(column_name) LIKE '%email%'
   OR LOWER(column_name) LIKE '%phone%'
   OR LOWER(column_name) LIKE '%ssn%'
   OR LOWER(column_name) LIKE '%name%'
ORDER BY table_schema, table_name, ordinal_position;

-- Freshness check pattern per Gold table
SELECT 'gold_daily_sales' AS table_name, MAX(order_date) AS max_business_date, COUNT(*) AS rows_cnt
FROM gold_daily_sales;
