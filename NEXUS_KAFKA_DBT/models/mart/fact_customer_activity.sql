SELECT
  pv.customer_id,
  COUNT(DISTINCT pv.event_id) AS total_page_views,
  COUNT(DISTINCT ce.cart_event_id) AS cart_actions,
  COUNT(DISTINCT o.order_id) AS orders,
  SUM(o.amount) AS revenue
FROM {{ ref('stg_page_views') }} pv
LEFT JOIN {{ ref('stg_cart_events') }} ce
  ON pv.customer_id = ce.customer_id
LEFT JOIN {{ ref('stg_orders') }} o
  ON pv.customer_id = o.customer_id
GROUP BY pv.customer_id