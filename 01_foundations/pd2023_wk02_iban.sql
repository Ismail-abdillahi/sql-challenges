-- Preppin' Data 2023 Week 2: International Bank Account Numbers
-- Practised: JOIN, REPLACE, string concatenation (||)

SELECT
    t.transaction_id,
    'GB'
        || s.check_digits
        || s.swift_code
        || REPLACE(t.sort_code, '-', '')
        || t.account_number AS iban
FROM pd2023_wk02_transactions AS t
INNER JOIN pd2023_wk02_swift_codes AS s
    ON t.bank = s.bank;
