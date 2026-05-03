SELECT *
FROM {{ ref('dim_customer') }}
WHERE credit_score < 300
   OR credit_score > 850