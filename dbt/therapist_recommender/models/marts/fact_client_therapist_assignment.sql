with ta_scores as (
    select * from {{ ref('stg_ta_scores') }}
),

final as (
    select
        client_id,
        min(therapist_id) as therapist_id
    from ta_scores
    group by 1
)

select * from final
