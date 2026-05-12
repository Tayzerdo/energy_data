with raw_data as (
    select * from {{ ref('raw_ember__power_sector_emissions') }}
),

renamed as (
    select
        entity_code AS country_alpha2_code,
        date as report_date,
        'PSE' as measureID,
        series as category, 
        emissions_mtco2 AS amount,
        'emissions_mtco2' as unit,
        share_of_emissions_pct,
        source

    from raw_data
    where entity_code is not null
        and is_aggregate_series = FALSE
)

select * from renamed