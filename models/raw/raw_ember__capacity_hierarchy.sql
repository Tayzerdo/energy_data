with source as (
    select * from {{ ref('ember_capacity_hierarchy') }}
)

select *
from source