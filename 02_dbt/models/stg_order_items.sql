{{ config(materialized='view') }}

select
    order_id,
    product_id,
    add_to_cart_order,
    reordered,
    eval_set
from {{ source('retail_silver', 'order_items') }}