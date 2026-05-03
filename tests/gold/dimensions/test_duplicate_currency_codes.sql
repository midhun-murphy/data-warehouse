SELECT currency_code, COUNT(*) AS cnt
FROM {{ ref('dim_currency') }}
GROUP BY currency_code
HAVING COUNT(*) > 1