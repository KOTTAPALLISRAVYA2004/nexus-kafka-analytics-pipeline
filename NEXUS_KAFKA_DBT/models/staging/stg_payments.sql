SELECT
  RECORD_CONTENT:payment_id::INT        AS payment_id,
  RECORD_CONTENT:order_id::INT          AS order_id,
  RECORD_CONTENT:customer_id::INT       AS customer_id,
  RECORD_CONTENT:amount::NUMBER         AS amount,
  RECORD_CONTENT:payment_method::STRING AS payment_method,
  RECORD_CONTENT:payment_status::STRING AS payment_status,
  RECORD_CONTENT:payment_time::TIMESTAMP AS payment_time
FROM {{ source('raw', 'payments_raw') }}
WHERE RECORD_CONTENT IS NOT NULL