with inventory_of_transmission as (
    select * from {{ ref('int_ember__measures') }}
)

select * from inventory_of_transmission 