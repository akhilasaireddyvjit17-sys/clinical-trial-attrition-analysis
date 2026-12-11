# Data Dictionary

Source: ClinicalTrials.gov API v2, pulled 2026-12-10. Built by `notebooks/02_clean_transform.ipynb`.

## trials (82,222 rows)

| Column | Type | Null % | Source | Description |
|---|---|---|---|---|
| nct_id | TEXT | 0.00 | Registry | Unique trial identifier (primary key) |
| title | TEXT | 0.00 | Registry | Brief title of the trial |
| phase_std | TEXT | 0.00 | Derived (regex, C-05) | PHASE2, PHASE2_3 or PHASE3 |
| status | TEXT | 0.00 | Registry | Overall recruitment status (e.g., COMPLETED, TERMINATED, RECRUITING) |
| intervention_type | TEXT | 0.00 | Derived | Single intervention type, or MULTIPLE if the trial combines several types |
| intervention_types | TEXT | 0.00 | Registry | All intervention types, separated by | |
| sponsor_name | TEXT | 0.00 | Registry | Lead sponsor name |
| sponsor_class | TEXT | 0.00 | Registry | Lead sponsor class (INDUSTRY, OTHER, NIH, FED, ...) |
| primary_therapeutic_area | TEXT | 0.00 | Derived (keyword map, C-07) | Area of the trial's first mapped condition, or Other |
| enrollment | REAL | 0.00 | Registry | Actual or anticipated number of participants (phase median if missing, C-04) |
| enrollment_type | TEXT | 0.06 | Registry | ACTUAL or ESTIMATED |
| enrollment_imputed | INTEGER | 0.00 | Derived (C-04) | 1 if enrollment was median-imputed, else 0 |
| start_date | DATE | 0.00 | Registry (C-02) | Trial start date (month-only dates set to day 1) |
| primary_completion_date | DATE | 0.04 | Registry (C-02) | Date the last participant was examined for the primary outcome |
| completion_date | DATE | 0.96 | Registry (C-02) | Date the trial ended (anticipated for ongoing trials) |
| last_update_date | DATE | 0.00 | Registry (C-02) | Last update posted - used to keep the latest record (C-09) |
| trial_duration_days | REAL | 0.00 | Derived (C-03, C-04) | Completion date - start date, in days |
| duration_imputed | INTEGER | 0.00 | Derived (C-04) | 1 if trial_duration_days was median-imputed, else 0 |
| enrollment_duration_days | REAL | 0.00 | Derived (C-03, C-04) | Primary completion date - start date, in days |
| enrollment_duration_imputed | INTEGER | 0.00 | Derived (C-04) | 1 if enrollment_duration_days was median-imputed, else 0 |
| has_results | INTEGER | 0.00 | Registry | 1 if the trial has posted results, else 0 |
| n_sites | INTEGER | 0.00 | Derived | Number of listed trial sites |

## trial_conditions (140,835 rows)

| Column | Type | Null % | Source | Description |
|---|---|---|---|---|
| nct_id | TEXT | 0.00 | Registry | Trial identifier (foreign key to trials) |
| condition_clean | TEXT | 0.00 | Derived (C-06) | Condition lower-cased, punctuation removed |
| therapeutic_area | TEXT | 0.00 | Derived (keyword map, C-07) | Mapped therapeutic area, or Other |

## sites (1,633,009 rows)

| Column | Type | Null % | Source | Description |
|---|---|---|---|---|
| nct_id | TEXT | 0.00 | Registry | Trial identifier (foreign key to trials) |
| facility | TEXT | 5.10 | Registry (JSON) | Site name |
| city | TEXT | 0.00 | Registry (JSON) | Site city |
| country | TEXT | 0.00 | Registry (JSON) | Site country |
| latitude | REAL | 2.67 | Registry (JSON) | Site latitude (for the map) |
| longitude | REAL | 2.67 | Registry (JSON) | Site longitude (for the map) |

## participant_flow (23,433 rows)

| Column | Type | Null % | Source | Description |
|---|---|---|---|---|
| nct_id | TEXT | 0.00 | Registry | Trial identifier (foreign key to trials) |
| started | REAL | 0.00 | Registry (JSON) | Participants STARTED in the first period, summed across arms |
| completed | REAL | 0.00 | Registry (JSON) | Participants COMPLETED in the last period, summed across arms |
| dropout_rate | REAL | 0.00 | Derived (C-10) | 1 - completed / started (0 to 1) |

## termination_reasons (10,389 rows)

| Column | Type | Null % | Source | Description |
|---|---|---|---|---|
| nct_id | TEXT | 0.00 | Registry | Trial identifier (foreign key to trials) |
| why_stopped_raw | TEXT | 0.00 | Registry | Free-text reason given by the sponsor |
| reason_category | TEXT | 0.00 | Derived (regex, C-08) | Safety, Efficacy/Futility, Enrollment/Accrual, Funding, Business/Strategic or Other |

## Cleaning log

| Cleaning step | Result |
|---|---|
| Raw trial table (rows x columns) | 95,989 x 18 |
| C-01 columns dropped (> 40% null) | 0 - why_stopped (86.97% null) kept as key field |
| C-05 Phase 1/2 trials removed (out of scope) | 13,767 |
| C-09 duplicate NCT IDs removed | 0 |
| Clean trial table (rows x columns) | 82,222 x 22 |
| C-04 durations imputed (phase median) | 860 |
| C-04 enrollment durations imputed | 59 |
| C-04 enrollment counts imputed | 39 |
| Phase values standardized | 100% (0 unmatched) |
| C-07 trials mapped to a therapeutic area | 90.1% |
| C-08 stopped trials with a categorized reason | 10,389 |
| C-10 trials with a valid dropout rate | 23,433 |
| Duplicate NCT IDs in clean trial table | 0 |

## Columns dropped under C-01 (> 40% null)

None. `why_stopped` (86.97% null) was kept as a key field: the registry only fills it for stopped trials.

## Fields not carried into the clean trial table

`phases` (replaced by phase_std), `study_type` (single value: INTERVENTIONAL), `conditions` (moved to trial_conditions), `why_stopped` (moved to termination_reasons).
