{{ config(materialized='table', file_format='delta') }}

with product_metrics as (

    select
        product_id,
        count(*) as total_order_items,
        sum(reordered) as reordered_items,
        round(avg(add_to_cart_order), 2)
            as avg_cart_position

    from {{ ref('stg_order_items') }}

    group by product_id

)

select
    p.product_id,
    p.product_name,
    p.aisle_id,
    p.department_id,
    coalesce(m.total_order_items, 0)
        as total_order_items,
    coalesce(m.reordered_items, 0)
        as reordered_items,
    m.avg_cart_position,

    {{ safe_percentage(
        'm.reordered_items',
        'm.total_order_items'
    ) }} as reorder_rate_pct

from {{ ref('stg_products') }} p

left join product_metrics m
    on p.product_id = m.product_id