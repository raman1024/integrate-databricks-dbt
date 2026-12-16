{{
    config(
        materialized = 'incremental',
        unique_key = 'customer_id'
    )
}}

SELECT
    *,
    CURRENT_TIMESTAMP() AS processed_at
    FROM {{
        source('walmart_databricks', 'customers')
    }}
    WHERE
    {% if is_incremental() %}
    updated_timestamp > (SELECT COALESCE(MAX(updated_timestamp), '1900-01-01') FROM {{ this }})
    {% endif %}