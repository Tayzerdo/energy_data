with raw_data as (
    select * from {{ source('ember', 'carbon_intensity')}}
)

select * 
from raw_data