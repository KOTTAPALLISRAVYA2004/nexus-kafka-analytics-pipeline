SELECT
  customer_id,
  MAX(name) AS name,
  MAX(email) AS email,
  MAX(city) AS city,
  MAX(loyalty_status) AS loyalty_status
FROM {{ ref('stg_customer_updates') }}
GROUP BY customer_id