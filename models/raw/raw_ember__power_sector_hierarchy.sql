with source as (
    select * from {{ ref('ember_power_sector_hierarchy') }}
)

select *
from source