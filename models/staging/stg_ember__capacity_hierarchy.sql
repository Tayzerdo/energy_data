with source as (
    select * from {{ ref('raw_ember__capacity_hierarchy') }}
),

renamed as (
    select
        hierarchy_id,
        hierarchy_name,
        level_0_category,
        level_1_category,
        category 
    from source
)

select * from renamed