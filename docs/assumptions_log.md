# Assumptions Log

Every assumption made during the project, so decisions are traceable.

| # | Date | Area | Assumption | Reason / impact |
|---|---|---|---|---|
| A-01 | 2026-12-10 | Tool path | SQLite + Power BI chosen | Quickest setup on Windows; same SQL features (CTEs, window functions) as PostgreSQL |
| A-02 | 2026-12-10 | Extraction | One JSON pull (with selected fields) is used for both the trial table and the detail data, instead of a separate CSV pull | Same filters and one source guarantee every record joins on nct_id; the trial table is flattened to data/raw/trials_raw.csv |
| A-03 | 2026-12-10 | Scope | Trials tagged PHASE1/PHASE2 (13,767) are returned by the API's Phase 2 filter but are out of scope | They will be removed in cleaning; Phase 2/3 kept as its own category |
| A-04 | 2026-12-10 | Scope | UNKNOWN and NOT_YET_RECRUITING trials are kept in the raw data but excluded from duration analysis | As defined in PRD Section 4.1 |