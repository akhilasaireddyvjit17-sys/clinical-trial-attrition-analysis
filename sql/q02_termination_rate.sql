-- q02_termination_rate.sql
-- Business question: What share of closed trials stopped early, overall and by phase?
-- Termination rate = (TERMINATED + SUSPENDED + WITHDRAWN) / all closed trials incl. COMPLETED (PRD KPI definition).
WITH closed AS (
    SELECT
        phase_std,
        CASE WHEN status IN ('TERMINATED', 'SUSPENDED', 'WITHDRAWN') THEN 1 ELSE 0 END AS stopped_early
    FROM trials
    WHERE status IN ('COMPLETED', 'TERMINATED', 'SUSPENDED', 'WITHDRAWN')
)
SELECT 'ALL PHASES' AS phase_std,
       COUNT(*) AS closed_trials,
       SUM(stopped_early) AS stopped_early,
       ROUND(100.0 * SUM(stopped_early) / COUNT(*), 2) AS termination_rate_pct
FROM closed
UNION ALL
SELECT phase_std,
       COUNT(*),
       SUM(stopped_early),
       ROUND(100.0 * SUM(stopped_early) / COUNT(*), 2)
FROM closed
GROUP BY phase_std;