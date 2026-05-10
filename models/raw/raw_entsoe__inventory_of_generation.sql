with raw_data as (
    select * from {{ source('entsoe', 'inventory_of_generation')}}
)

select * 
from raw_data