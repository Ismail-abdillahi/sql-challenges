-- Preppin' Data 2023 Week 1: The Data Source Bank
-- https://preppindata.blogspot.com/2023/01/2023-week-1-data-source-bank.html
-- Practised: SPLIT_PART, CASE, converting text dates, CTEs, GROUP BY
-- Each output repeats the CTE so it can run on its own.

-- Output 1: total value by bank
WITH cleaned AS (
    SELECT
        SPLIT_PART(transaction_code, '-', 1) AS bank,
        CASE online_or_in_person
            WHEN 1 THEN 'Online'
            WHEN 2 THEN 'In-Person'
        END AS online_or_in_person,
        DAYNAME(TO_TIMESTAMP(transaction_date, 'DD/MM/YYYY HH24:MI:SS')) AS transaction_day,
        customer_code,
        value
    FROM pd2023_wk01
)
SELECT bank, SUM(value) AS total_value
FROM cleaned
GROUP BY bank;

-- Output 2: total value by bank, channel and day
WITH cleaned AS (
    SELECT
        SPLIT_PART(transaction_code, '-', 1) AS bank,
        CASE online_or_in_person
            WHEN 1 THEN 'Online'
            WHEN 2 THEN 'In-Person'
        END AS online_or_in_person,
        DAYNAME(TO_TIMESTAMP(transaction_date, 'DD/MM/YYYY HH24:MI:SS')) AS transaction_day,
        customer_code,
        value
    FROM pd2023_wk01
)
SELECT bank, online_or_in_person, transaction_day, SUM(value) AS total_value
FROM cleaned
GROUP BY bank, online_or_in_person, transaction_day;

-- Output 3: total value by bank and customer
WITH cleaned AS (
    SELECT
        SPLIT_PART(transaction_code, '-', 1) AS bank,
        CASE online_or_in_person
            WHEN 1 THEN 'Online'
            WHEN 2 THEN 'In-Person'
        END AS online_or_in_person,
        DAYNAME(TO_TIMESTAMP(transaction_date, 'DD/MM/YYYY HH24:MI:SS')) AS transaction_day,
        customer_code,
        value
    FROM pd2023_wk01
)
SELECT bank, customer_code, SUM(value) AS total_value
FROM cleaned
GROUP BY bank, customer_code;
