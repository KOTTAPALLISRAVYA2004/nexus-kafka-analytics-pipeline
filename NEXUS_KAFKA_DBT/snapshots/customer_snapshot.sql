{% snapshot customer_snapshot %}
 
{{
  config(
    target_schema='staging',
    unique_key='customer_id',
    strategy='timestamp',
    updated_at='update_time'
  )
}}
 
SELECT * FROM {{ ref('stg_customer_updates') }}
 
{% endsnapshot %}