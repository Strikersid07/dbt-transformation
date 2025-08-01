{{ config(materialized='table') }}

SELECT
    id,
    title,
    author,
    ingest_time
FROM {{ source('hive', 'posts_hudi') }}
