with raw_data as (
    select * from {{ ref('raw_ember__installed_capacity') }}
),

renamed as (
    select
        entity_code AS country_alpha3_code,
        date as report_date,
        'IC' as measure_id,
        series as category, 
        capacity_gw AS amount,
        'capacity_gw' as unit,
        capacity_w_per_capita as capacity_per_capita,
        source

    from raw_data
    where entity_code is not null
        and is_aggregate_series = FALSE
)

select * from renamed