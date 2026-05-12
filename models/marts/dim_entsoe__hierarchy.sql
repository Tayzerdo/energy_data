with stg_data as (
    select * from {{ ref('int_entsoe__hierarchy') }}
)

select * 
from stg_data