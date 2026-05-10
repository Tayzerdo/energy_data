with raw_data as (
    select * from {{ source('entsoe', 'monthly_domestic_values')}}
)

select * 
from raw_data