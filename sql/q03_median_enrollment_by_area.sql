-- q03_median_enrollment_by_area.sql
-- Business question: What is the typical (median) trial size in each therapeutic area?
-- SQLite has no MEDIAN function, so the median is found with window functions:
-- rank each area's trials by enrollment and average the middle value (odd n) or the two middle values (even n).
-- Imputed enrollment values and the 'Other' area are excluded.
WITH area_trials AS (
    SELECT DISTINCT c.therapeutic_area, t.nct_id, t.enrollment
    FROM trial_conditions c
    JOIN trials t ON t.nct_id = c.nct_id
    WHERE c.therapeutic_area <> 'Other'
      AND t.enrollment_imputed = 0
),
ranked AS (
    SELECT therapeutic_area,
           enrollment,
           ROW_NUMBER() OVER (PARTITION BY therapeutic_area ORDER BY enrollment) AS rn,
           COUNT(*)     OVER (PARTITION BY therapeutic_area)                     AS n
    FROM area_trials
)
SELECT therapeutic_area,
       MAX(n)          AS trials,
       AVG(enrollment) AS median_enrollment
FROM ranked
WHERE rn IN ((n + 1) / 2, (n + 2) / 2)
GROUP BY therapeutic_area
ORDER BY median_enrollment DESC;