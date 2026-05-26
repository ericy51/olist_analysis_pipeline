with gad7_scores as (
    select * from {{ ref('stg_gad7_scores') }}
),

score_dates as (
    select
        client_id,
        min(gad_7_updated_datetime_est) as first_score_date,
        max(gad_7_updated_datetime_est) as last_score_date,
        count(client_id) as score_count
    from gad7_scores
    group by 1
),

final as (
    select
        sco.client_id,
        sco.score_count,
        sco.first_score_date,
        gad1.gad_7_score as first_gad_7_score,
        sco.last_score_date,
        gad2.gad_7_score as last_gad_7_score,
        (gad1.gad_7_score - gad2.gad_7_score) * -1 as gad_7_improvement
    from score_dates as sco
    left join gad7_scores as gad1
        on
            sco.client_id = gad1.client_id
            and sco.first_score_date = gad1.gad_7_updated_datetime_est
    left join gad7_scores as gad2
        on
            sco.client_id = gad2.client_id
            and sco.last_score_date = gad2.gad_7_updated_datetime_est
)

select * from final
