SELECT
  RECORD_CONTENT:cart_event_id::INT AS cart_event_id,
  RECORD_CONTENT:customer_id::INT   AS customer_id,
  RECORD_CONTENT:product_id::INT    AS product_id,
  RECORD_CONTENT:action::STRING     AS action,
  RECORD_CONTENT:quantity::INT      AS quantity,
  RECORD_CONTENT:event_time::TIMESTAMP AS event_time
FROM {{ source('raw', 'cart_events_raw') }}
WHERE RECORD_CONTENT IS NOT NULL