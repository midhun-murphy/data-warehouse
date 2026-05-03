{{
    config(
        materialized='incremental',
        alias='dim_currency',
        schema=var('gold_schema'),
        unique_key='currency_id',
        incremental_strategy='delete+insert'
    )
}}

SELECT
    currency_id,
    currency_code,
    created_at
FROM
    {{ ref('stg_dim_currency') }}