--DROP SCHEMA dev.defualt_staging CASCADE;
--DESCRIBE raw.jobs.raw_job_postings;
SELECT COUNT(*) FROM dev.default_staging.stg_job_postings
UNION ALL
SELECT COUNT(*) FROM dev.default_staging.stg_job_skills;

SELECT column_name, comment
FROM dev.information_schema.columns
WHERE table_schema = 'default_staging'
  AND table_name = 'stg_job_postings';

SELECT
    search_term,
    COUNT(*) AS postings
FROM dev.default_staging.stg_job_postings
GROUP BY search_term

DROP SCHEMA dev.default_staging CASCADE;

SELECT
  job_salary,
  salary_min,
  salary_max,
  salary_avg,
  salary_period,
  salary_currency
FROM 
  dev.staging.stg_job_postings
WHERE job_salary IS NOT NULL;

--Intermediate tests
SELECT COUNT(*)
FROM dev.intermediate.int_skill_observations;

-- Marts tests
SELECT COUNT(*) AS rows, COUNT(DISTINCT job_id) AS jobs
FROM dev.marts.fct_job_postings;

--Analysis tests
SELECT
    search_term,
    COUNT(*) AS postings
FROM `dev`.`staging`.`stg_job_postings`
WHERE search_term = 'Data Engineer'
GROUP BY search_term
UNION ALL
SELECT
    search_term,
    COUNT(*) AS postings
FROM `dev`.`staging`.`stg_job_postings`
WHERE search_term = 'Data Analyst'
GROUP BY search_term
UNION ALL
SELECT
    search_term,
    COUNT(*) AS postings
FROM `dev`.`staging`.`stg_job_postings`
WHERE search_term = 'Data Scientist'
GROUP BY search_term;

SELECT
  job_id,
  search_term,
  job_title,
  salary_min,
  salary_max,
  salary_period,
  salary_currency
FROM dev.staging.stg_job_postings
WHERE salary_period = 'year'
  AND COALESCE(salary_max, salary_min) >= 1000000
  AND salary_currency = 'USD';

SELECT
  searched_at
FROM
  dev.staging.stg_job_postings
ORDER BY searched_at;

SELECT *
  -- job_id,
  -- job_title,
  -- salary_min,
  -- salary_max,
  -- dbt_valid_from,
  -- dbt_valid_to
FROM
  dev.snapshots.job_postings_snapshot
-- WHERE dbt_valid_to IS NOT NULL
WHERE job_id = '11ea4e57e124886fa823d8281d684a9a';

SELECT *
FROM
  dev.snapshots.job_postings_snapshot
WHERE dbt_valid_to IS NOT NULL;

SELECT 
  company_name,
  COUNT(DISTINCT job_id) AS jobs_changed
FROM 
  dev.snapshots.job_postings_snapshot
WHERE dbt_valid_to IS NOT NULL
GROUP BY company_name
ORDER BY jobs_changed DESC;

SELECT COUNT(*)
FROM dev.snapshots.job_postings_snapshot;

SELECT
  operation,
  operationMetrics['numOutputRows'] AS rows_written,
  operationMetrics['numSourceRows'] AS rows_merged_in,
  operationMetrics['numTargetRowsUpdated'] AS rows_updated,
  operationMetrics['numTargetRowsInserted'] AS rows_inserted
FROM (DESCRIBE HISTORY dev.marts.fct_job_postings)
WHERE operation IN ('CREATE OR REPLACE TABLE AS SELECT', 'MERGE')
ORDER BY version DESC;

SELECT MAX(search_date)
FROM dev.marts.fct_job_postings;