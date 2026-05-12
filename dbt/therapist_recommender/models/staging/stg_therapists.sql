with source as (
    select * from {{ source('raw', 'therapists') }}
),

cleaned as (
    select
        provider_id as therapist_id,
        npi,
        primary_clinic_id,
        mbc_specialty_types,
        first_start_date,
        last_end_date,
        specialties,
        in_person,
        provider_age,
        nullif(trim(first_name), '') as first_name,
        nullif(trim(last_name), '') as last_name,
        nullif(trim(email), '') as email,
        nullif(trim(credentials), '') as credentials,
        nullif(trim(employment_type), '') as employment_type,
        nullif(trim(gender), '') as gender,
        nullif(trim(provider_ethnicity), '') as provider_ethnicity

    from source
    where provider_id is not null  -- drop rows with no identifier
)

select * from cleaned
