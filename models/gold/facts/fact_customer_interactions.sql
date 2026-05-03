{{
    config(
        materialized='view',
        alias='fact_customer_interactions',
        schema=var('gold_schema'),
        unique_key='interaction_id',
        incremental_strategy='delete+insert',
        primary_key='interaction_id',
        distribution='even'
    )
}}
WITH source_data as (
    SELECT
        interaction_id,
        date_id,
        channel_id,

        interaction_type,
        interaction_rating,
        getdate() as created_at
        FROM {{ ref('stg_fact_customer_interactions') }}
)
SELECT
    s.date_id,
    s.interaction_id,
    d.date AS interaction_date,


    s.channel_id,
    ch.channel_name,
    s.interaction_type,
    s.interaction_rating
FROM source_data s
INNER JOIN {{ ref('dim_dates') }} d
    ON s.date_id = d.date_id

INNER JOIN {{ ref('dim_channels') }} ch
    ON s.channel_id = ch.channel_id