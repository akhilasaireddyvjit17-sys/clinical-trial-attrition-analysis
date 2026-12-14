-- q07_trial_starts_by_year.sql
-- Business question: How has the number of new Phase II/III trials changed over time?
-- Trials started per year, a running (cumulative) total with a window SUM,
-- and the change versus the previous year with LAG().
WITH yearly AS (
    SELECT CAST(strftime('%Y', start_date) AS INTEGER) AS start_year,
           COUNT(*)                                    AS trials_started
    FROM trials
    WHERE start_date IS NOT NULL
    GROUP BY start_year
)
SELECT
    start_year,
    trials_started,
    SUM(trials_started) OVER (ORDER BY start_year
                              ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total,
    trials_started - LAG(trials_started) OVER (ORDER BY start_year)            AS change_vs_prior_year
FROM yearly
ORDER BY start_year;