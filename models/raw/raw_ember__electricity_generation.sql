with raw_data as (
    select * from {{ source('ember', 'electricity_generation') }}
)

select * 
from raw_data