with source_gen as (
    select distinct
        measure_itemid,
        measure_item,
        category_id,
        category,
        source
    from {{ ref('stg_entsoe__inventory_of_generation') }}
),

source_trans as (
    select distinct
        measure_itemid,
        measure_item,
        category_id,
        category,
        source
    from {{ ref('stg_entsoe__inventory_of_transmission') }}
),

source_domestic as (
    select distinct
        measure_itemid,
        measure_item,
        category_id,
        category,
        source
    from {{ ref('stg_entsoe__monthly_domestic_values') }}
),

source_capacity as (
    select distinct
        measure_itemid,
        measure_item,
        category_id,
        category,
        source
    from {{ ref('stg_entsoe__net_generation_capacity') }}
),

source_physical as (
    select distinct
        measure_itemid,
        measure_item,
        category_id,
        category,
        source
    from {{ ref('stg_entsoe__physical_energy_power_flows') }}
),

unioned as (
    select * from source_gen
    union
    select * from source_trans
    union
    select * from source_domestic
    union
    select * from source_capacity
    union
    select * from source_physical
)

select *
from unioned
where measure_itemid is not null