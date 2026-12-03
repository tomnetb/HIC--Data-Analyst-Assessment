-- HIC Data Analyst assessment | SQLite | Dec 2025-Nov 2026
-- Missing observations remain NULL (not zero). National row is excluded from district outputs.
-- Malaria source contains RDT positive and negative counts. Positives are a proxy for confirmed cases;
-- tests conducted are calculated as positive + negative RDTs. This limitation is disclosed in README.

DROP VIEW IF EXISTS malaria_clean_view;
CREATE VIEW malaria_clean_view AS
SELECT CAST(periodid AS INTEGER) period_id, TRIM(periodname) period_name, TRIM(organisationunitid) organisation_unit_id, TRIM(organisationunitname) district_name,
CAST("Rapid diagnostic test for Malaria positive" AS REAL) malaria_rdt_positive,
CAST("Rapid diagnostic test for Malaria negative" AS REAL) malaria_rdt_negative,
CAST("Rapid diagnostic test for Malaria positive" AS REAL)+CAST("Rapid diagnostic test for Malaria negative" AS REAL) malaria_rdt_tests_conducted,
100.0*CAST("Rapid diagnostic test for Malaria positive" AS REAL)/NULLIF(CAST("Rapid diagnostic test for Malaria positive" AS REAL)+CAST("Rapid diagnostic test for Malaria negative" AS REAL),0) malaria_rdt_positivity_rate_pct
FROM malaria_raw;

DROP VIEW IF EXISTS maternal_health_clean_view;
CREATE VIEW maternal_health_clean_view AS SELECT CAST(periodid AS INTEGER) period_id, TRIM(periodname) period_name, TRIM(organisationunitid) organisation_unit_id, TRIM(organisationunitname) district_name, CAST("ANC 1st visit" AS REAL) anc_first_visit FROM maternal_health_raw;

DROP VIEW IF EXISTS immunisation_clean_view;
CREATE VIEW immunisation_clean_view AS SELECT CAST(periodid AS INTEGER) period_id, TRIM(periodname) period_name, TRIM(organisationunitid) organisation_unit_id, TRIM(organisationunitname) district_name, CAST("Penta 3 Coverage <1y" AS REAL) penta3_coverage_pct FROM immunisation_raw;

-- 1. Latest-month district malaria summary, highest positivity first.
WITH latest AS (SELECT MAX(period_id) p FROM malaria_clean_view)
SELECT district_name,period_name,malaria_rdt_positive AS confirmed_cases_proxy,malaria_rdt_tests_conducted AS tests_conducted_proxy,malaria_rdt_positivity_rate_pct AS positivity_rate_pct,CASE WHEN malaria_rdt_positivity_rate_pct>100 THEN 'ERROR: >100%' WHEN malaria_rdt_positivity_rate_pct IS NULL THEN 'MISSING' ELSE 'OK' END data_quality_flag FROM malaria_clean_view WHERE period_id=(SELECT p FROM latest) AND district_name<>'Sierra Leone' ORDER BY positivity_rate_pct DESC;

-- 2. National monthly malaria trend.
SELECT period_name,period_id,malaria_rdt_positive AS national_confirmed_cases_proxy,malaria_rdt_tests_conducted AS national_tests_conducted_proxy,malaria_rdt_positivity_rate_pct FROM malaria_clean_view WHERE district_name='Sierra Leone' ORDER BY period_id;

-- 3. Completeness by district and programme.
WITH r AS (SELECT district_name,'Malaria' programme,period_id,CASE WHEN malaria_rdt_positive IS NOT NULL AND malaria_rdt_negative IS NOT NULL THEN 1 ELSE 0 END reported FROM malaria_clean_view WHERE district_name<>'Sierra Leone' UNION ALL SELECT district_name,'Maternal health',period_id,CASE WHEN anc_first_visit IS NOT NULL THEN 1 ELSE 0 END FROM maternal_health_clean_view WHERE district_name<>'Sierra Leone' UNION ALL SELECT district_name,'Immunisation',period_id,CASE WHEN penta3_coverage_pct IS NOT NULL THEN 1 ELSE 0 END FROM immunisation_clean_view WHERE district_name<>'Sierra Leone') SELECT district_name,programme,COUNT(DISTINCT period_id) months_expected,SUM(reported) months_reported,ROUND(100.0*SUM(reported)/COUNT(DISTINCT period_id),2) completeness_pct FROM r GROUP BY district_name,programme ORDER BY district_name,programme;

-- 3b. Three districts with lowest average completeness across programmes.
WITH r AS (SELECT district_name,'Malaria' programme,period_id,CASE WHEN malaria_rdt_positive IS NOT NULL AND malaria_rdt_negative IS NOT NULL THEN 1 ELSE 0 END reported FROM malaria_clean_view WHERE district_name<>'Sierra Leone' UNION ALL SELECT district_name,'Maternal health',period_id,CASE WHEN anc_first_visit IS NOT NULL THEN 1 ELSE 0 END FROM maternal_health_clean_view WHERE district_name<>'Sierra Leone' UNION ALL SELECT district_name,'Immunisation',period_id,CASE WHEN penta3_coverage_pct IS NOT NULL THEN 1 ELSE 0 END FROM immunisation_clean_view WHERE district_name<>'Sierra Leone'), p AS (SELECT district_name,programme,100.0*SUM(reported)/COUNT(DISTINCT period_id) pct FROM r GROUP BY district_name,programme), o AS (SELECT district_name,ROUND(AVG(pct),2) overall_completeness_pct FROM p GROUP BY district_name) SELECT * FROM o ORDER BY overall_completeness_pct LIMIT 3;

-- 4. Combined district summary, latest available month.
WITH latest AS (SELECT MAX(period_id) p FROM malaria_clean_view) SELECT m.district_name,m.period_name,m.malaria_rdt_positive,m.malaria_rdt_tests_conducted,m.malaria_rdt_positivity_rate_pct,h.anc_first_visit,i.penta3_coverage_pct FROM malaria_clean_view m LEFT JOIN maternal_health_clean_view h ON h.district_name=m.district_name AND h.period_id=m.period_id LEFT JOIN immunisation_clean_view i ON i.district_name=m.district_name AND i.period_id=m.period_id WHERE m.period_id=(SELECT p FROM latest) AND m.district_name<>'Sierra Leone' ORDER BY m.district_name;

-- 5. Data-quality flags: positivity above 100%.
SELECT * FROM malaria_clean_view WHERE malaria_rdt_positivity_rate_pct>100;
