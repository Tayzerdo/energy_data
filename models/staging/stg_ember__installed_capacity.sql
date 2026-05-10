with raw_data as (
    select * from {{ ref('raw_ember__installed_capacity') }}
),

renamed as (
    select
        entity_code AS country_alpha2_code,
        date as report_date,
        series, 
        capacity_gw AS amount,
        capacity_w_per_capita,
        source

    from raw_data
)

select * from renamed