with inventory_of_transmission as (
    select measure_itemid,
        category_id,
        country_alpha2_code,
        report_date,
        unit_number,
        amount,
        source
    from {{ ref('stg_entsoe__inventory_of_transmission') }}
),
inventory_of_generation as (
    select measure_itemid,
        category_id,
        country_alpha2_code,
        report_date,
        unit_number,
        amount,
        source
    from {{ ref('stg_entsoe__inventory_of_generation') }}
),

unioned as (
    select * from inventory_of_transmission
    union
    select * from inventory_of_generation

)
select *
from unioned