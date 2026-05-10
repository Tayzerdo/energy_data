with raw_data as (
    select * from {{ source('static_data', 'country_codes')}}
)

select * 
from raw_data