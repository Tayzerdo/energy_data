with capacity as (
    select
        hierarchy_id,
        hierarchy_name,
        level_0_category,
        level_1_category,
        NULL as level_2_category, -- Capacity only goes to Level 1
        NULL as level_3_category, -- Capacity only goes to Level 1
        category 
    from {{ ref('stg_ember__capacity_hierarchy') }}
),

generation as (
    select
        hierarchy_id,
        hierarchy_name,
        level_0_category,
        level_1_category,
        level_2_category,
        level_3_category,
        category 
    from {{ ref('stg_ember__generation_hierarchy') }}
),

power_sector as (
    select
        hierarchy_id,
        hierarchy_name,
        level_0_category,
        level_1_category,
        level_2_category,
        level_3_category,
        category 
    from {{ ref('stg_ember__power_sector_hierarchy') }}
),

carbon_intensity as (
    select
        'CI' as hierarchy_id,
        'Carbon intensity' as hierarchy_name,
        NULL as level_0_category,
        NULL as level_1_category,
        NULL as level_2_category,
        NULL as level_3_category,
        'Carbon intensity' as category
    from {{ ref('stg_ember__power_sector_hierarchy') }}
),

unioned as (
    select * from capacity
    union all
    select * from generation
    union all
    select * from power_sector
)

select * from unioned