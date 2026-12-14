# Assumptions Log

Every assumption made during the project, so decisions are traceable.

| # | Date | Area | Assumption | Reason / impact |
|---|---|---|---|---|
| A-01 | 2026-12-10 | Tool path | SQLite + Power BI chosen | Quickest setup on Windows; same SQL features (CTEs, window functions) as PostgreSQL |
| A-02 | 2026-12-10 | Extraction | One JSON pull (with selected fields) is used for both the trial table and the detail data, instead of a separate CSV pull | Same filters and one source guarantee every record joins on nct_id; the trial table is flattened to data/raw/trials_raw.csv |
| A-03 | 2026-12-10 | Scope | Trials tagged PHASE1/PHASE2 (13,767) are returned by the API's Phase 2 filter but are out of scope | They will be removed in cleaning; Phase 2/3 kept as its own category |
| A-04 | 2026-12-10 | Scope | UNKNOWN and NOT_YET_RECRUITING trials are kept in the raw data but excluded from duration analysis | As defined in PRD Section 4.1 |
| A-05 | 2026-12-10 | Dates | Month-only dates (YYYY-MM) are set to the 1st of the month | About a third of registry dates have no day; may shift durations by up to 30 days |
| A-06 | 2026-12-10 | Dates | For ongoing trials, completion dates are the sponsor's anticipated dates | Their durations are planned, not actual; duration KPIs use COMPLETED trials only |
| A-07 | 2026-12-10 | Imputation | Missing durations and enrollment are filled with the median of the same phase, with flag columns | Imputed rows are excluded from Week 3 statistics |
| A-08 | 2026-12-10 | Conditions | Conditions are split on "\|" only, not on commas | The API returns conditions as a list; commas are part of names like "Carcinoma, Non-Small-Cell Lung" |
| A-09 | 2026-12-10 | Therapeutic areas | Areas are matched in priority order (Oncology first); a trial's primary area is its first mapped condition | Avoids counting "lung cancer" as Respiratory; trials can still appear in several areas in trial_conditions |
| A-10 | 2026-12-10 | Stop reasons | Reasons are matched in priority order (Safety first), after removing negated phrases such as "no safety issues"; Business/Strategic includes sponsor, administrative and investigator-related decisions | A reason that mentions several causes is counted once, under the highest-priority category |
| A-11 | 2026-12-11 | Interventions | intervention_type = the single type, or MULTIPLE when a trial combines several types | Keeps the dashboard drill-down (Phase → Area → Intervention type) simple; the full list stays in intervention_types |
| A-12 | 2026-12-11 | Storage | data/processed/sites.csv (138 MB) is not committed | Above GitHub's 50 MB limit; rebuilt by running notebooks 01 and 02 |
| A-13 | 2026-12-14 | Dates | Start years after 2026 are planned dates; years such as 2040, 2050 and 2099 are sponsor placeholders | Kept in the data but noted; trend analysis focuses on 2010–2026 |