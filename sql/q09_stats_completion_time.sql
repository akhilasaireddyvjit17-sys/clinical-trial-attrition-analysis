-- q09_stats_completion_time.sql
-- Purpose: export for the Week 3 Excel statistics (descriptive statistics, histogram, normality).
-- One row per COMPLETED trial with its real (non-imputed) duration in days.
-- Imputed durations are excluded so the statistics are not pulled towards the median (PRD C-04).
SELECT nct_id,
       phase_std,
       trial_duration_days
FROM trials
WHERE status = 'COMPLETED'
  AND duration_imputed = 0
  AND trial_duration_days IS NOT NULL
ORDER BY phase_std, nct_id;