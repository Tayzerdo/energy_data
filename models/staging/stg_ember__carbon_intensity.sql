with raw_data as (
    select * from {{ ref('raw_ember__carbon_intensity') }}
),

renamed as (
    select
        entity_code AS country_alpha2_code,
        date as report_date,
        emissions_intensity_gco2_per_kwh AS amount,
        source

    from raw_data
)

select * from renamed