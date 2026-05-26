with geolocation as (
    select * from {{ ref("stg_geolocation") }}
)

select * from geolocation
