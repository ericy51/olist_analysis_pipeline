with source as (
    select * from {{ source('raw', 'clients') }}
),

cleaned as (
    select
        client_id,
        intake_gad_7_score,
        intake_phq_9_score,
        client_age,
        nullif(trim(client_location), '') as client_location,
        nullif(trim(client_pronouns), '') as client_pronouns,
        nullif(trim(client_gender), '') as client_gender,
        nullif(trim(onboarding_form_gender), '') as onboarding_form_gender,
        nullif(trim(onboarding_form_sexual_identity), '')
        as onboarding_form_sexual_identity,
        nullif(trim(onboarding_form_race_ethnicity), '')
        as onboarding_form_race_ethnicity,
        nullif(trim(onboarding_form_main_reason_seeking_care), '')
        as onboarding_form_main_reason_seeking_care,
        nullif(trim(supercategory), '') as supercategory,
        nullif(trim(institution), '') as institution,
        nullif(trim(first_baseline_primary_dx_category), '')
        as first_baseline_primary_dx_category,
        nullif(trim(most_recent_physical_zip_code), '')
        as most_recent_physical_zip_code

    from source
    where client_id is not null and client_is_test = false
)

select * from cleaned
