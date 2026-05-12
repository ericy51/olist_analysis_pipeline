with therapists as (
    select * from {{ ref('stg_therapists') }}
),

final as (
    select *
    from therapists
)

select * from final
