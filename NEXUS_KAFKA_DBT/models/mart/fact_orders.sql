SELECT
  customer_id,
  COUNT(*) AS total_orders,
  SUM(order_amount) AS total_revenue,
  MIN(order_time) AS first_order_time,
  MAX(order_time) AS last_order_time
FROM {{ ref('int_order_payment') }}
GROUP BY customer_id