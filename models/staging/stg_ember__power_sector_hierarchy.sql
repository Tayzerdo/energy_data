with source as (
    select * from {{ ref('ember_power_sector_hierarchy') }}
),

renamed as (
    select
        hierarchy_id,
        hierarchy_name,
        level_0_category, -- e.g., Demand
        level_1_category, -- e.g., Total Generation
        level_2_category, -- e.g., Clean / Fossil
        level_3_category, -- e.g., Renewables / Nuclear
        category
    from source
)

select * from renamed