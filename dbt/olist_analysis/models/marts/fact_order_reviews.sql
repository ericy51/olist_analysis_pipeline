with orders as (
    select * from {{ ref("stg_order_reviews") }}
)

select * from orders
