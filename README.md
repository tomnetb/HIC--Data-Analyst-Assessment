# HIC Data Analyst — Take-Home Technical Assignment

This repository contains a reproducible analysis of three DHIS2 programme exports for Sierra Leone, using SQLite and SQL. It follows the assignment's requested folder structure and explicitly documents outstanding items.

## Project status at submission preparation

- [X] Malaria CSV (RDT positive and negative)
- [X] Maternal health CSV (ANC 1st visit)
- [X] Immunisation CSV (Penta 3 Coverage <1y)
- [X] Indicator/data notes and source inventory
- [X] SQLite database, cleaning views, commented SQL and analytical CSV outputs
- [ ] Separate DHIS2 organisation-unit hierarchy CSV showing each district's parent region
- [ ] Actual Apache Superset dashboard export ZIP
- [ ] Two screenshots of the finished dashboard (or permitted DHIS2 Data Visualizer fallback screenshots)

**Important:** The dashboard and hierarchy items are not falsely marked complete. The Superset local installation did not start successfully. DHIS2 Data Visualizer screenshots was used.

## Repository structure

```text
README.md
task1/
  raw_data/                 # three received DHIS2 CSV exports + clearly labelled hierarchy template
  data_notes.md
  source_file_inventory.csv
task2/
  hic_health.db             # SQLite database
  cleaning_and_analysis.sql
  outputs/                  # four required analytical outputs plus clean/QA exports
task3/
  dashboard_notes.md
  screenshots/              # instructions only; no fabricated screenshots
  SUPERSET_EXPORT_REQUIRED.txt
```



## Data and methods

- **Source period:** December 2025–November 2026 (12 months).
- **Geography:** Sierra Leone national aggregate and 13 districts. National rows are used for national trend analysis only and excluded from district-level summaries.
- **District names:** District names are trimmed and standardized; original source labels are preserved in the raw CSV files.
- **Missing values:** Missing values remain SQL NULL, not zero. Completeness is calculated as the share of the 12 expected months with a non-null reported value.
- **Malaria limitation:** The export contains RDT-positive and RDT-negative counts, not fields explicitly named confirmed cases and tests conducted. Positive RDTs are used as a proxy for confirmed cases; positive + negative RDTs are used as a proxy for RDTs conducted. Positivity = positive / (positive + negative) × 100.
- **Maternal health:** ANC 1st visit (first antenatal care visit) was selected as the maternal health indicator. It represents the number of first antenatal care visits reported by district and month. The export contains 168 records, with 8 missing values. Missing observations were retained as SQL NULL rather than treated as zero. This indicator measures reported service utilization and should not be interpreted as the total number of pregnant women or as an ANC coverage rate.
- **Immunisation:** Penta 3 Coverage <1y is a percentage and is not summed.
- **Data quality check:** A malaria positivity rate above 100% is flagged as a data-quality error. No such rows were found in the supplied extract.

## Run the SQL

Open `task2/hic_health.db` with DB Browser for SQLite, or use SQLite CLI. The database contains raw tables and cleaned views. The full commented SQL is in `task2/cleaning_and_analysis.sql`.

## Outstanding Task 1 and Task 3 items

1. ⁠I could not export the organization unit list from DHIS2 with district names and parent region.
2. ⁠I also could not complete the dashboard in Apache or  Superset or Preset.oi

## AI use disclosure

AI assistance was used to inspect the supplied CSVs, draft and validate SQL, calculate analytical outputs, and prepare documentation. Source values and limitations are retained; proxy definitions and incomplete deliverables are disclosed.
