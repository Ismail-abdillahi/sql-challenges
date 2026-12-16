WITH all_months AS (
    SELECT *, 1 AS month FROM pd2023_wk04_january
    UNION ALL SELECT *, 2  FROM pd2023_wk04_february
    UNION ALL SELECT *, 3  FROM pd2023_wk04_march
    UNION ALL SELECT *, 4  FROM pd2023_wk04_april
    UNION ALL SELECT *, 5  FROM pd2023_wk04_may
    UNION ALL SELECT *, 6  FROM pd2023_wk04_june
    UNION ALL SELECT *, 7  FROM pd2023_wk04_july
    UNION ALL SELECT *, 8  FROM pd2023_wk04_august
    UNION ALL SELECT *, 9  FROM pd2023_wk04_september
    UNION ALL SELECT *, 10 FROM pd2023_wk04_october
    UNION ALL SELECT *, 11 FROM pd2023_wk04_november
    UNION ALL SELECT *, 12 FROM pd2023_wk04_december
),
pivoted AS (
    SELECT
        id,
        DATE_FROM_PARTS(2023, month, joining_day) AS joining_date,
        MAX(CASE WHEN demographic = 'Account Type'  THEN value END) AS account_type,
        MAX(CASE WHEN demographic = 'Date of Birth' THEN value END) AS date_of_birth,
        MAX(CASE WHEN demographic = 'Ethnicity'     THEN value END) AS ethnicity
    FROM all_months
    GROUP BY id, joining_date
)
SELECT *
FROM pivoted
QUALIFY ROW_NUMBER() OVER (PARTITION BY id ORDER BY joining_date) = 1;
