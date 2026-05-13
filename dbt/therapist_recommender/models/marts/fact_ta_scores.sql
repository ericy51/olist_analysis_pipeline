with ta_scores as (
    select * from {{ ref('stg_ta_scores') }}
),

final as (
    select *
    from ta_scores
)

select * from final
