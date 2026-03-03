SELECT
  RECORD_CONTENT:event_id::INT      AS event_id,
  RECORD_CONTENT:customer_id::INT   AS customer_id,
  RECORD_CONTENT:page::STRING       AS page,
  RECORD_CONTENT:device::STRING     AS device,
  RECORD_CONTENT:event_time::TIMESTAMP AS event_time
FROM {{ source('raw', 'page_views_raw') }}
WHERE RECORD_CONTENT IS NOT NULL