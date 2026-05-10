with raw_data as (
    select * from {{ source('ember', 'electricity_demand') }}
)

select * 
from raw_data