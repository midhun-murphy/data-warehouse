SELECT *
FROM {{ ref('dim_customer') }}
WHERE email IS NOT NULL
  AND email NOT LIKE '%@%.%'