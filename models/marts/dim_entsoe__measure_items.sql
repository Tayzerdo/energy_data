with stg_data as (
    select * from {{ ref('int_entsoe__measure_items') }}
)

select * 
from stg_data