SELECT *
FROM {{ ref('fact_daily_transactions') }}
WHERE txn_amount < 0