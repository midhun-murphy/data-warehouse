SELECT *
FROM {{ ref('dim_customer') }}
WHERE customer_id IS NULL