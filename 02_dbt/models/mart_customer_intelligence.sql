{{ config(materialized='table', file_format='delta') }}

with customer_metrics as (

    select
        user_id,
        count(*) as total_orders,
        sum(basket_size) as total_items,
        round(avg(basket_size), 2) as avg_basket_size,
        round(avg(days_since_prior_order), 2)
            as avg_days_between_orders,
        sum(reordered_items) as total_reordered_items,
        round(
            100.0 * sum(reordered_items) / sum(basket_size),
            2
        ) as reorder_rate_pct

    from {{ ref('int_order_baskets') }}

    group by user_id
)

select *,
    case
        when total_orders >= 10 and reorder_rate_pct >= 50
            then 'Frequent repeat'
        when total_orders >= 10
            then 'Frequent explorer'
        when reorder_rate_pct >= 50
            then 'Repeat-oriented'
        else 'Occasional explorer'
    end as customer_segment

from customer_metrics