with hierarchy as (
    select * from {{ ref('int_ember__hierarchy') }}
)
select * 
from hierarchy