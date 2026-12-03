# Task 1 — DHIS2 data notes

## Extracts received
- **Malaria:** Rapid diagnostic test for Malaria positive and Rapid diagnostic test for Malaria negative, by organisation unit and month. These are RDT result counts; positive results are used as a proxy for confirmed cases, and positive + negative results as a proxy for RDTs conducted. They are not guaranteed to represent every malaria confirmation method or all tests.
- **Maternal health:** ANC 1st visit, by organisation unit and month.
- **Immunisation:** Penta 3 Coverage <1y, by organisation unit and month. This is a percentage/coverage indicator and must not be summed.
- **Period:** December 2025 through November 2026 (12 monthly periods).
- **Geography:** Sierra Leone national aggregate and 13 districts in the programme extracts. District-level analyses exclude the national row to avoid double counting.

## Initial data quality observations
- Malaria: 168 rows (national + 13 districts × 12 months); 9 rows have missing positive/negative RDT values.
- Maternal health: 168 rows; 8 missing ANC 1st visit values.
- Immunisation: 168 rows; 32 missing Penta 3 coverage values across national and district records.
- Missing observations are retained as NULL, not replaced with zero. This distinguishes non-reporting from a true zero.
- The separate organisation-unit hierarchy export showing each district's parent region has **not yet been obtained**. `organisation_units_TEMPLATE_NOT_DHIS2_EXPORT.csv` is only a blank template and is not presented as a DHIS2 export.

## Indicator limitation
The malaria export did not provide fields explicitly named “confirmed cases” and “tests conducted”. The analysis therefore labels RDT-positive counts and positive-plus-negative RDT counts as proxies and explains this limitation in the README and SQL comments.
