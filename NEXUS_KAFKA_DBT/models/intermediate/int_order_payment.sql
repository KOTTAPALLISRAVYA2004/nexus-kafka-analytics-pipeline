SELECT
  o.order_id,
  o.customer_id,
  o.amount AS order_amount,
  p.amount AS payment_amount,
  p.payment_status,
  o.order_time,
  p.payment_time
FROM {{ ref('stg_orders') }} o
LEFT JOIN {{ ref('stg_payments') }} p
  ON o.order_id = p.order_id