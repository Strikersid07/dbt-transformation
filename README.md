# dbt-transformation

This repo contains DBT transformation logic for a big data pipeline using Trino.

## Structure
- models/
- macros/
- seeds/
- dbt_project.yml

## Adapter
- dbt-trino

## Backend
- Hive Metastore on HDFS
- Query via Trino
- Schema pushed to Ignite
