with source_counts as (

    select
        order_id,
        eval_set,
        count(*) as item_count,
        sum(case when reordered = 1 then 1 else 0 end)
            as reorder_count
    from {{ ref('stg_order_items') }}
    group by order_id, eval_set

),

target_counts as (

    select
        order_id,
        eval_set,
        basket_size,
        reordered_items
    from {{ ref('int_order_baskets') }}

)

select
    coalesce(s.order_id, t.order_id) as order_id,
    s.item_count as source_items,
    t.basket_size as target_items,
    s.reorder_count as source_reorders,
    t.reordered_items as target_reorders

from source_counts s

full outer join target_counts t
    on s.order_id = t.order_id
    and s.eval_set = t.eval_set

where s.order_id is null
   or t.order_id is null
   or not (s.item_count <=> t.basket_size)
   or not (s.reorder_count <=> t.reordered_items)