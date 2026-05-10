with raw_data as (
    select * from {{ ref('raw_ember__power_sector_emissions') }}
),

renamed as (
    select
        entity_code AS country_alpha2_code,
        date as report_date,
        series, 
        emissions_mtco2 AS amount,
        share_of_emissions_pct,
        source

    from raw_data
)

select * from renamed