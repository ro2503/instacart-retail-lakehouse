select
    product_id,
    count_if(dbt_valid_to is null) as current_versions

from {{ ref('snap_product_history') }}

group by product_id

having count_if(dbt_valid_to is null) != 1