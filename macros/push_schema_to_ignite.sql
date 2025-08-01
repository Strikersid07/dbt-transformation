{% macro push_schema_to_ignite(table_name) %}
    {% set sql %}
    CREATE TABLE IF NOT EXISTS ignite.public.{{ table_name }} (
        id INT,
        userId INT,
        title_upper VARCHAR,
        body VARCHAR,
        ingest_time TIMESTAMP
    );
    {% endset %}

    {{ log("Pushing schema to Ignite for table: " ~ table_name, info=True) }}
    {% do run_query(sql) %}
{% endmacro %}
