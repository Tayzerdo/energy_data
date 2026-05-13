with carbon_intensity as (
    select
        country_alpha3_code,
        report_date,
        measure_id,
        category, 
        amount,
        unit,
        null::float as share_of_pct, -- Unique to EG/PSE
        null::float as capacity_per_capita, -- Unique to IC
        source
    from {{ ref('stg_ember__carbon_intensity') }}
),

electricity_generation as (
    select
        country_alpha3_code,
        report_date,
        measure_id,
        category, 
        amount,
        unit,
        share_of_pct,
        null::float as capacity_per_capita,
        source
    from {{ ref('stg_ember__electricity_generation') }}
),

installed_capacity as (
    select
        country_alpha3_code,
        report_date,
        measure_id,
        category, 
        amount,
        unit,
        null::float as share_of_pct,
        capacity_per_capita,
        source
    from {{ ref('stg_ember__installed_capacity') }}
),

power_sector_emissions as (
    select
        -- Note: Ensured this uses alpha3 to match others if possible
        country_alpha3_code, 
        report_date,
        measure_id,
        category, 
        amount,
        unit,
        share_of_pct,
        null::float as capacity_per_capita,
        source
    from {{ ref('stg_ember__power_sector_emissions') }}
),

unioned as (
    select * from carbon_intensity
    union all
    select * from electricity_generation
    union all
    select * from installed_capacity
    union all
    select * from power_sector_emissions
)

select * from unioned