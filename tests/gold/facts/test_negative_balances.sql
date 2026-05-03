SELECT *
FROM {{ ref('fact_daily_balances') }}
WHERE closing_balance < 0
   OR opening_balance < 0