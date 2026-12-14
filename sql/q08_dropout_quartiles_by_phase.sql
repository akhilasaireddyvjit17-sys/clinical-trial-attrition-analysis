-- q08_dropout_quartiles_by_phase.sql
-- Business question: How is participant dropout distributed within each phase?
-- NTILE(4) splits each phase's trials into quartiles by dropout rate (1 = lowest dropout).
-- For each quartile: number of trials, the dropout range and the average.
WITH flow AS (
    SELECT t.phase_std,
           p.dropout_rate,
           NTILE(4) OVER (PARTITION BY t.phase_std ORDER BY p.dropout_rate) AS dropout_quartile
    FROM participant_flow p
    JOIN trials t ON t.nct_id = p.nct_id
)
SELECT
    phase_std,
    dropout_quartile,
    COUNT(*)                    AS trials,
    ROUND(MIN(dropout_rate), 4) AS min_dropout,
    ROUND(MAX(dropout_rate), 4) AS max_dropout,
    ROUND(AVG(dropout_rate), 4) AS avg_dropout
FROM flow
GROUP BY phase_std, dropout_quartile
ORDER BY phase_std, dropout_quartile;