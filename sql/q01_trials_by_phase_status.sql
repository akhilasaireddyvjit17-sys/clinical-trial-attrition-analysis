-- q01_trials_by_phase_status.sql
-- Business question: How many Phase II/III trials are in each phase and status,
-- and what share of each phase does every status represent?
SELECT
    phase_std,
    status,
    COUNT(*) AS trials,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY phase_std), 1) AS pct_of_phase
FROM trials
GROUP BY phase_std, status
ORDER BY phase_std, trials DESC;