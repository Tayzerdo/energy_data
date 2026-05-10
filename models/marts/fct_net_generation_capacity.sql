with net_generation_capacity as (
    select * from {{ ref('int_entsoe__net_generation_capacity') }}
)

select * from net_generation_capacity 