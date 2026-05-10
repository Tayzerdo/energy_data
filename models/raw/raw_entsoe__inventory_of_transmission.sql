with raw_data as (
    select * from {{ source('entsoe', 'inventory_of_transmission')}}
)

select * 
from raw_data