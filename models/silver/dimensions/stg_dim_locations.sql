{{
    config(
        materialized='incremental',
        alias='stg_dim_locations',
        schema=var('silver_schema'),
        unique_key='location_id',
        incremental_strategy='delete+insert'
    )
}}

SELECT
    location_id,
    city,
    state,
    country,
    GETDATE() as created_at
FROM
    {{ var('bronze_schema') }}.ext_locations