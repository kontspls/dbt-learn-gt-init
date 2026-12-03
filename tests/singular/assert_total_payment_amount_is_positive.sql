{{ config(enabled = false) }}

select
    order_id,
    amount as total_amount
from {{ ref ('fct_orders') }}
where amount <= 0

-- this test checks for any orders with a total payment amount that is less than or equal to zero and FAILS