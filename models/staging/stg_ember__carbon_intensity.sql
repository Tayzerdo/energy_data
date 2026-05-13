with raw_data as (
    select * from {{ ref('raw_ember__carbon_intensity') }}
),

renamed as (
    select
        entity_code AS country_alpha3_code,
        date as report_date,
        'CI' as measure_id,
        'Carbon intensity' as category, 
        emissions_intensity_gco2_per_kwh AS amount,
        'gco2_per_kwh' as unit,
        source

    from raw_data
    where entity_code is NOT NULL
)

select * from renamed