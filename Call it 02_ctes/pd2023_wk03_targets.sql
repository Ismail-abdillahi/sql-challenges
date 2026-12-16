-- Preppin' Data 2023 Week 3: Targets for DSB
-- Practised: CTEs, UNPIVOT, QUARTER(), joining on two columns

WITH dsb_actuals AS (
    SELECT
        CASE online_or_in_person
            WHEN 1 THEN 'Online'
            WHEN 2 THEN 'In-Person'
        END AS online_or_in_person,
        QUARTER(TO_TIMESTAMP(transaction_date, 'DD/MM/YYYY HH24:MI:SS')) AS quarter,
        SUM(value) AS value
    FROM pd2023_wk01
    WHERE transaction_code LIKE 'DSB%'
    GROUP BY 1, 2
),
targets AS (
    SELECT
        online_or_in_person,
        REPLACE(quarter, 'Q', '')::INT AS quarter,
        quarterly_target
    FROM pd2023_wk03_targets
        UNPIVOT (quarterly_target FOR quarter IN (q1, q2, q3, q4))
)
SELECT
    a.online_or_in_person,
    a.quarter,
    a.value,
    t.quarterly_target,
    a.value - t.quarterly_target AS variance_to_target
FROM dsb_actuals AS a
INNER JOIN targets AS t
    ON a.online_or_in_person = t.online_or_in_person
   AND a.quarter = t.quarter;
