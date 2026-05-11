with hierarchy as (
    select * from {{ ref('ember_generation_hierarchy') }}
)
select * 
from hierarchy