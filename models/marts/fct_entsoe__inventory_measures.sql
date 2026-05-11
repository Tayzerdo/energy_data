with inventory_of_transmission as (
    select * from {{ ref('int_entsoe__inventory_measures') }}
)

select * from inventory_of_transmission 