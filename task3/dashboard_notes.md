# Task 3 — Dashboard notes

## Status
The Apache Superset local installation did not reach a running web application, so a finished Superset dashboard has not been created or exported. No dashboard ZIP or screenshots are fabricated in this submission.

## Required dashboard design (to complete in Superset or Preset.io)
1. Bar chart: district malaria RDT positivity rate for November 2026, sorted descending.
2. Line chart: national monthly malaria RDT-positive count, December 2025–November 2026.
3. Table: combined district summary for November 2026 (malaria RDT-positive proxy, RDT conducted proxy, positivity rate, ANC 1st visit, Penta 3 coverage).
4. District filter applied across charts.
5. Plain-language note: “RDT positivity is the percentage of recorded positive RDT results among recorded positive and negative RDT results. It is not a measure of all malaria tests unless all testing methods are represented in the source.”

## Design decisions and limitations
The requested dashboard should prioritise district comparison, a national trend, and a single district-level summary. The malaria values are RDT-based proxies, not explicitly labelled confirmed cases and tests conducted. Missing values remain blank rather than being shown as zero. Penta 3 coverage is a percentage and must not be aggregated by summing.

## If more time were available
I would finish the dashboard in Superset/Preset, add a district filter that controls all three views, validate the parent-region mapping against the DHIS2 organisation-unit hierarchy, and export the dashboard ZIP and at least two genuine browser screenshots.
