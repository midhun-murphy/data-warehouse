SELECT f.*
FROM {{ ref('fact_customer_interactions') }} f
LEFT JOIN {{ ref('dim_location') }} l
  ON f.location_id = l.location_id
WHERE l.location_id IS NULL