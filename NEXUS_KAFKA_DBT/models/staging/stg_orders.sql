SELECT
  RECORD_CONTENT:order_id::INT        AS order_id,
  RECORD_CONTENT:customer_id::INT     AS customer_id,
  RECORD_CONTENT:amount::NUMBER       AS amount,
  RECORD_CONTENT:currency::STRING     AS currency,
  RECORD_CONTENT:status::STRING       AS status,
  RECORD_CONTENT:order_time::TIMESTAMP AS order_time
FROM {{ source('raw', 'orders_raw') }}
WHERE RECORD_CONTENT IS NOT NULL