{{
    config(
        materialized='incremental',
        alias='dim_transaction_type',
        schema=var('gold_schema'),
        unique_key='transaction_type_id',
        incremental_strategy='delete+insert'
    )
}}

SELECT
    transaction_type_id,
    description,
    created_at
FROM
    {{ ref('stg_dim_transaction_type') }}