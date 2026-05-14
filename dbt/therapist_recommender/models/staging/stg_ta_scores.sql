with source as (
    select * from {{ source('raw', 'ta_scores') }}
),

cleaned as (
    select
        client_id,
        clinic_id,
        provider_id as therapist_id,
        therapeutic_alliance_finalized_datetime_est,
        therapeutic_alliance_completion_rank_order
    from source
    where client_id is not null
)

select * from cleaned
