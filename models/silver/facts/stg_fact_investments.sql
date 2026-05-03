{{
    config(
        materialized='incremental',
        alias='stg_fact_daily_investments',
        schema=var('silver_schema'),
        unique_key='investment_id',
        incremental_strategy='delete+insert',
        primary_key='investment_id',
        sort_key='date_id',
        distribution='even'
    )
}}
SELECT
    investment_id,
    date_id,
    investment_type_id,
    account_id,
    amount_invested,
    investment_return,
    GETDATE() as created_at
FROM
    {{ var('bronze_schema') }}.ext_fact_investments