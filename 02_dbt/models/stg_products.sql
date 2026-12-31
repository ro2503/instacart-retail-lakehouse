{{ config(materialized='view') }}

select
    product_id,
    product_name,
    aisle_id,
    department_id
from {{ source('retail_silver', 'products') }}