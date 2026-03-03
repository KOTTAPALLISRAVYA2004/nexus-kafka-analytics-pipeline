SELECT
  RECORD_CONTENT:customer_id::INT   AS customer_id,
  RECORD_CONTENT:name::STRING       AS name,
  RECORD_CONTENT:email::STRING      AS email,
  RECORD_CONTENT:city::STRING       AS city,
  RECORD_CONTENT:loyalty_status::STRING AS loyalty_status,
  RECORD_CONTENT:update_time::TIMESTAMP AS update_time
FROM {{ source('raw', 'customer_updates_raw') }}
WHERE RECORD_CONTENT IS NOT NULL