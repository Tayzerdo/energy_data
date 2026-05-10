with raw_data as (
    select * from {{ source('entsoe', 'net_generation_capacity')}}
)

select * 
from raw_data