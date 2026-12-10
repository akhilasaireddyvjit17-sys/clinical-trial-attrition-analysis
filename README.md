# Clinical Trial Optimization & Attrition Analysis (Pfizer R&D case study)

End-to-end analytics project on Phase II/III interventional clinical trials from ClinicalTrials.gov: why trials are delayed, why they stop early, and where participants drop out.

**Status:** Week 1 – Data extraction & preparation (in progress)

## Tool Path
| Decision | Choice | Reason |
|---|---|---|
| Database | SQLite (`trials.db`) | File-based, zero setup, built into Python |
| BI tool | Power BI Desktop | Windows; connects to processed CSVs and query exports |

## Data Source
- **ClinicalTrials.gov API v2** (U.S. National Library of Medicine): https://clinicaltrials.gov/api/v2/studies
- Query parameters and download date: *to be recorded after the full pull (Week 1, Day 2)*

## Repository Structure
```
data/raw/          downloaded files (not committed - re-create with 01_extract.ipynb)
data/processed/    clean tables
data/exports/      SQL query outputs for Excel and Power BI
notebooks/         01_extract, 02_clean_transform, 03_load_database
src/               reusable Python functions
sql/               schema.sql + q01-q08 queries
excel/             statistical workbook
dashboard/         Power BI file + screenshots
docs/              data dictionary, ERD, findings memo, assumptions log, evidence
```

## Tools & References
- Python (pandas, requests, re, SQLAlchemy), SQLite, Microsoft Excel (Analysis ToolPak), Power BI Desktop, Git/GitHub
- ClinicalTrials.gov API documentation: https://clinicaltrials.gov/data-api/api
- AI assistant (Claude) used for learning and debugging support
