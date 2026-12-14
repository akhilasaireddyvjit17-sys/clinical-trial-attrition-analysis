-- q06_rank_dropout_by_area.sql
-- Business question: Which therapeutic areas have the highest participant dropout?
-- Top 10 areas by average dropout rate, ranked with RANK().
-- Areas need at least 20 trials with results, so one or two trials cannot top the ranking by chance.
-- DISTINCT avoids counting a trial twice when it lists two conditions in the same area.
WITH trial_area AS (
    SELECT DISTINCT p.nct_id, c.therapeutic_area, p.dropout_rate
    FROM participant_flow p
    JOIN trial_conditions c ON c.nct_id = p.nct_id
    WHERE c.therapeutic_area <> 'Other'
),
area_dropout AS (
    SELECT therapeutic_area,
           COUNT(*)                    AS trials_with_results,
           ROUND(AVG(dropout_rate), 4) AS avg_dropout_rate
    FROM trial_area
    GROUP BY therapeutic_area
    HAVING COUNT(*) >= 20
),
ranked AS (
    SELECT *, RANK() OVER (ORDER BY avg_dropout_rate DESC) AS dropout_rank
    FROM area_dropout
)
SELECT *
FROM ranked
WHERE dropout_rank <= 10
ORDER BY dropout_rank;