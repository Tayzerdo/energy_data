with raw_data as (
    select * from {{ source('ember', 'installed_capacity') }}
)

select * 
from raw_data