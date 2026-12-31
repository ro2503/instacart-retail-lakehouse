{{ config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key='order_id',
    file_format='delta'
) }}

select
    order_id,
    user_id,
    order_number,
    eval_set,
    basket_size,
    reordered_items,
    reorder_rate_pct

from {{ ref('int_order_baskets') }}

{% if is_incremental() %}

where order_number between
    {{ var('replay_start', 1) }}
    and {{ var('replay_end', 2) }}

{% else %}

where order_number <= {{ var('replay_end', 2) }}

{% endif %}