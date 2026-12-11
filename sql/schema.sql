-- schema.sql
-- Relational schema for the clinical trial attrition database (SQLite).
-- 5 tables, all linked on nct_id. Run by notebooks/03_load_database.ipynb before loading data.

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS termination_reasons;
DROP TABLE IF EXISTS participant_flow;
DROP TABLE IF EXISTS sites;
DROP TABLE IF EXISTS trial_conditions;
DROP TABLE IF EXISTS trials;

-- One row per trial
CREATE TABLE trials (
    nct_id                      TEXT PRIMARY KEY,
    title                       TEXT,
    phase_std                   TEXT NOT NULL CHECK (phase_std IN ('PHASE2', 'PHASE2_3', 'PHASE3')),
    status                      TEXT NOT NULL,
    intervention_type           TEXT,
    intervention_types          TEXT,
    sponsor_name                TEXT,
    sponsor_class               TEXT,
    primary_therapeutic_area    TEXT,
    enrollment                  REAL,
    enrollment_type             TEXT,
    enrollment_imputed          INTEGER CHECK (enrollment_imputed IN (0, 1)),
    start_date                  TEXT,      -- ISO 'YYYY-MM-DD'
    primary_completion_date     TEXT,
    completion_date             TEXT,
    last_update_date            TEXT,
    trial_duration_days         REAL,
    duration_imputed            INTEGER CHECK (duration_imputed IN (0, 1)),
    enrollment_duration_days    REAL,
    enrollment_duration_imputed INTEGER CHECK (enrollment_duration_imputed IN (0, 1)),
    has_results                 INTEGER CHECK (has_results IN (0, 1)),
    n_sites                     INTEGER
);

-- One row per trial x condition
CREATE TABLE trial_conditions (
    nct_id           TEXT NOT NULL REFERENCES trials (nct_id),
    condition_clean  TEXT NOT NULL,
    therapeutic_area TEXT NOT NULL,
    PRIMARY KEY (nct_id, condition_clean)
);

-- One row per trial x site
CREATE TABLE sites (
    site_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    nct_id    TEXT NOT NULL REFERENCES trials (nct_id),
    facility  TEXT,
    city      TEXT,
    country   TEXT,
    latitude  REAL,
    longitude REAL
);

-- One row per trial with posted participant-flow results
CREATE TABLE participant_flow (
    nct_id       TEXT PRIMARY KEY REFERENCES trials (nct_id),
    started      INTEGER NOT NULL CHECK (started > 0),
    completed    INTEGER NOT NULL,
    dropout_rate REAL NOT NULL CHECK (dropout_rate BETWEEN 0 AND 1)
);

-- One row per stopped trial with a stated reason
CREATE TABLE termination_reasons (
    nct_id          TEXT PRIMARY KEY REFERENCES trials (nct_id),
    why_stopped_raw TEXT,
    reason_category TEXT NOT NULL CHECK (reason_category IN
        ('Safety', 'Efficacy/Futility', 'Enrollment/Accrual', 'Funding', 'Business/Strategic', 'Other'))
);

-- Indexes on join and filter columns (PRD 6.4)
CREATE INDEX idx_trials_phase      ON trials (phase_std);
CREATE INDEX idx_trials_status     ON trials (status);
CREATE INDEX idx_tc_nct            ON trial_conditions (nct_id);
CREATE INDEX idx_tc_area           ON trial_conditions (therapeutic_area);
CREATE INDEX idx_sites_nct         ON sites (nct_id);
CREATE INDEX idx_sites_country     ON sites (country);