-- q10_stats_dropout_by_phase.sql
-- Purpose: export for the Week 3 two-sample t-test (dropout rate: Phase II vs Phase III).
-- One row per trial with a valid participant-flow table. PHASE2_3 is included but will be
-- reported separately and excluded from the t-test (PRD hypothesis specification).
SELECT p.nct_id,
       t.phase_std,
       p.started,
       p.completed,
       p.dropout_rate
FROM participant_flow p
JOIN trials t ON t.nct_id = p.nct_id
ORDER BY t.phase_std, p.nct_id;