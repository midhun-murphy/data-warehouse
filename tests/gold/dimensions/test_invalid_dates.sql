SELECT *
FROM {{ ref('dim_date') }}
WHERE date > CURRENT_DATE
   OR year < 2000