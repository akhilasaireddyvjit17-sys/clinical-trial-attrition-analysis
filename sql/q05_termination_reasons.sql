-- q05_termination_reasons.sql
-- Business question: Why do trials stop early, and does the mix of reasons differ by phase?
-- Share of each reason within its phase (window SUM) and the reason's rank within the phase (RANK).
WITH reasons AS (
    SELECT t.phase_std, r.reason_category
    FROM termination_reasons r
    JOIN trials t ON t.nct_id = r.nct_id
)
SELECT
    phase_std,
    reason_category,
    COUNT(*) AS stopped_trials,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY phase_std), 1) AS pct_of_phase,
    RANK() OVER (PARTITION BY phase_std ORDER BY COUNT(*) DESC)              AS reason_rank
FROM reasons
GROUP BY phase_std, reason_category
ORDER BY phase_std, reason_rank;