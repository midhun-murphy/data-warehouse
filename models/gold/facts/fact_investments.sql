{{
    config(
        materialized='view',
        alias='fact_daily_investments',
        schema=var('gold_schema'),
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
    FROM {{ ref('stg_fact_investments') }}