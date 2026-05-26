with products as (
    select * from {{ ref("stg_products") }}
),

cat_translation as (
    select * from {{ ref("stg_product_category_name_translation") }}
),


final as (
    select
        p.*,
        t.product_category_name_english
    from products as p
    left join cat_translation as t
        on p.product_category_name = t.product_category_name
)

select * from final
