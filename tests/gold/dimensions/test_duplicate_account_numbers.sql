SELECT account_number, COUNT(*) AS cnt
FROM {{ ref('dim_account') }}
GROUP BY account_number
HAVING COUNT(*) > 1