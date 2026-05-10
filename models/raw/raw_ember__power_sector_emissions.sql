with raw_data as (
    select * from {{ source('ember', 'power_sector_emissions') }}
)

select * 
from raw_data