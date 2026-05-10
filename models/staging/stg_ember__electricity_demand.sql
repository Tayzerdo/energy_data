with raw_data as (
    select * from {{ ref('raw_ember__electricity_demand') }}
),

renamed as (
    select
        entity_code AS country_alpha2_code,
        date as report_date,
        demand_twh AS amount,
        source

    from raw_data
)

select * from renamed