{{ config(enabled = false) }}

{% set old_query=ref('fct_orders_deprecated') %}

-- this is your newly built dbt model 
{% set new_query=ref('fct_orders') %}

{{ audit_helper.compare_and_classify_query_results(
    old_query,
    new_query,
    primary_key_columns = ["order_id"]
) }}