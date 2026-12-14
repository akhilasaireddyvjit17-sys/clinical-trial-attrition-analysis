-- q04_time_to_termination.sql
-- Business question: How long do trials run before they are stopped, by phase and therapeutic area?
-- A CTE isolates TERMINATED and SUSPENDED trials; days to stop = completion date - start date.
-- WITHDRAWN trials are excluded because they stopped before enrolling anyone.
-- Areas need at least 10 stopped trials in a phase so averages are not driven by one or two trials.
WITH stopped AS (
    SELECT DISTINCT
        t.nct_id,
        t.phase_std,
        c.therapeutic_area,
        julianday(t.completion_date) - julianday(t.start_date) AS days_to_stop
    FROM trials t
    JOIN trial_conditions c ON c.nct_id = t.nct_id
    WHERE t.status IN ('TERMINATED', 'SUSPENDED')
      AND t.start_date IS NOT NULL
      AND t.completion_date IS NOT NULL
      AND c.therapeutic_area <> 'Other'
)
SELECT
    phase_std,
    therapeutic_area,
    COUNT(*)                         AS stopped_trials,
    ROUND(AVG(days_to_stop), 1)      AS avg_days_to_termination,
    ROUND(AVG(days_to_stop) / 30.44, 1) AS avg_months_to_termination
FROM stopped
WHERE days_to_stop > 0
GROUP BY phase_std, therapeutic_area
HAVING COUNT(*) >= 10
ORDER BY phase_std, avg_days_to_termination;