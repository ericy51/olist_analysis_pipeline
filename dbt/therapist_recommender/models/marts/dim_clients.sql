with clients as (
    select * from {{ ref('stg_clients') }}
),

final as (
    select *
    from clients where onboarding_form_race_ethnicity is not null
)

select * from final
