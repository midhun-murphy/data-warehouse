{{
    config(
        materialized='incremental',
        alias='dim_loans',
        schema=var('gold_schema'),
        unique_key='loan_id',
        incremental_strategy='delete+insert'
    )
}}

SELECT
    loan_id,
    loan_type,
    loan_amount,
    interest_rate,
    created_at
FROM
    {{ ref('stg_dim_loans') }}