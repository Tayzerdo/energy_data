with raw_data as (
    select * from {{ source('entsoe', 'physical_energy_power_flows')}}
)

select * 
from raw_data