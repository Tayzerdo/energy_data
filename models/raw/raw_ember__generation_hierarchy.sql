with source as (
    select * from {{ ref('ember_generation_hierarchy') }}
)

select *
from source