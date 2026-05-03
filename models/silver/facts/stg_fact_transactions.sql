{{
    config(
        materialized='incremental',
        alias='stg_fact_daily_transactions',
        schema=var('silver_schema'),
        unique_key='transaction_id',
        incremental_strategy='delete+insert',
        primary_key='transaction_id',
        sort_key='txn_date_id',
        distribution='even'
    )
}}
SELECT
    transaction_id,
    customer_id,
    txn_date_id,
    channel_id,
    account_id,
    txn_type_id,
    location_id,
    txn_amount,
    txn_status,
    GETDATE() as created_at
FROM
    {{ var('bronze_schema') }}.ext_fact_transactions