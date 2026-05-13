with raw_data as (
    select * from {{ ref('raw_ember__electricity_generation') }}
),

renamed as (
    select
        entity_code as country_alpha3_code,
        date as report_date,
        'EG' as measure_id,
        series as category, 
        generation_twh as amount,
        'generation_twh' as unit,
        share_of_generation_pct as share_of_pct,
        source

    from raw_data
    where 
        entity_code is not null
        and is_aggregate_series = FALSE
)

select * from renamed