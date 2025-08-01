{{ config(materialized='table') }}

{% do push_schema_to_ignite('final_posts') %}

SELECT
    id,
    title,
    author,
    ingest_time
FROM {{ ref('stg_posts') }}
