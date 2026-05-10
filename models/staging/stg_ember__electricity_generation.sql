with raw_data as (
    select * from {{ ref('raw_ember__electricity_generation') }}
),

renamed as (
    select
        entity_code AS country_alpha2_code,
        date as report_date,
        series, 
        generation_twh AS amount,
        share_of_generation_pct,
        source

    from raw_data
)

select * from renamed