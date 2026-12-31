{{ config(materialized='table', file_format='delta') }}

with basket_summary as (

    select
        order_id,
        eval_set,
        count(*) as basket_size,
        sum(case when reordered = 1 then 1 else 0 end)
            as reordered_items

    from {{ ref('stg_order_items') }}

    group by order_id, eval_set

)

select
    o.order_id,
    o.user_id,
    o.order_number,
    o.order_dow,
    o.order_hour_of_day,
    o.days_since_prior_order,
    o.eval_set,
    b.basket_size,
    b.reordered_items,
    round(
        b.reordered_items * 100.0 / b.basket_size,
        2
    ) as reorder_rate_pct

from {{ ref('stg_orders') }} o

inner join basket_summary b
    on o.order_id = b.order_id
    and o.eval_set = b.eval_set