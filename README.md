# HIC Data Analyst — Take-Home Technical Assignment

This repository contains a reproducible analysis of three DHIS2 programme exports for Sierra Leone, using SQLite and SQL. It follows the assignment's requested folder structure and explicitly documents outstanding items.

## Project status at submission preparation
- [x] Malaria CSV (RDT positive and negative)
- [x] Maternal health CSV (ANC 1st visit)
- [x] Immunisation CSV (Penta 3 Coverage <1y)
- [x] Indicator/data notes and source inventory
- [x] SQLite database, cleaning views, commented SQL and analytical CSV outputs
- [ ] Separate DHIS2 organisation-unit hierarchy CSV showing each district's parent region
- [ ] Actual Apache Superset dashboard export ZIP
- [ ] Two screenshots of the finished dashboard (or permitted DHIS2 Data Visualizer fallback screenshots)

**Important:** The dashboard and hierarchy items are not falsely marked complete. The Superset local installation did not start successfully. Per the assignment's fallback guidance, Preset.io or DHIS2 Data Visualizer screenshots may be used, with the limitation documented.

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
- Source period: December 2025–November 2026 (12 months).
- Geography: Sierra Leone national aggregate and 13 districts. National rows are used for national trend only and excluded from district-level summaries.
- District names are trimmed; source labels are preserved in the raw CSVs.
- Missing values remain SQL NULL, not zero. Completeness is the share of the 12 expected months with a non-null reported value.
- **Malaria limitation:** the export contains RDT-positive and RDT-negative counts, not fields explicitly named confirmed cases and tests conducted. Positive RDTs are used as a proxy for confirmed cases; positive + negative RDTs are used as a proxy for RDTs conducted. Positivity = positive / (positive + negative) × 100.
- **Immunisation:** Penta 3 Coverage <1y is a percentage and is not summed.
- A positivity rate above 100% is flagged as a data-quality error; no such rows were found in the supplied extract.

## Run the SQL
Open `task2/hic_health.db` with DB Browser for SQLite, or use SQLite CLI. The database contains raw tables and cleaned views. The full commented SQL is in `task2/cleaning_and_analysis.sql`.

## Outstanding Task 1 and Task 3 items
1. Export the organisation-unit list from DHIS2 with district names and parent-region relationships. Replace the template with the actual export and update the inventory.
2. Complete the dashboard in Apache Superset or Preset.io. If neither is available, use the assignment-approved DHIS2 Data Visualizer screenshot fallback and document it. Include the genuine dashboard export ZIP only if it is actually exported from Superset.

## AI use disclosure
AI assistance was used to inspect the supplied CSVs, draft and validate SQL, calculate analytical outputs, and prepare documentation. Source values and limitations are retained; proxy definitions and incomplete deliverables are disclosed.
