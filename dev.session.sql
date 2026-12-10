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