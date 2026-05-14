with source as (
    select * from {{ source('raw', 'gad7_scores') }}
),

cleaned as (
    select
        client_id,
        gad_7_updated_datetime_est,
        gad_7_score,
        gad_7_completion_rank_order
    from source
    where gad_7_score is not null
)

select * from cleaned
