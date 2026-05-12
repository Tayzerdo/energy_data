with inventory_of_transmission as (
    select measure_itemid,
        category_id,
        country_alpha2_code,
        '' as to_country_alpha2_code,
        report_date,
        amount,
        unit_number,
        source
    from {{ ref('stg_entsoe__inventory_of_transmission') }}
),
inventory_of_generation as (
    select measure_itemid,
        category_id,
        country_alpha2_code,
        '' as to_country_alpha2_code,
        report_date,
        amount,
        unit_number,
        source
    from {{ ref('stg_entsoe__inventory_of_generation') }}
),
monthly_domestic_values as (
    select measure_itemid,
        category_id,
        country_alpha2_code,
        '' as to_country_alpha2_code,
        report_date,
        amount,
        null as unit_number,
        source
    from {{ ref('stg_entsoe__monthly_domestic_values') }} 
),
net_generation_capacity as (
    select measure_itemid,
        category_id,
        country_alpha2_code,
        '' as to_country_alpha2_code,
        report_date,
        amount,
        null as unit_number,
        source
    from {{ ref('stg_entsoe__net_generation_capacity') }}
),
physical_energy_power_flows as (
    select measure_itemid,
        category_id,
        from_country_alpha2_code as country_alpha2_code,
        to_country_alpha2_code,
        report_date,
        amount,
        null as unit_number,
        source
    from {{ ref('stg_entsoe__physical_energy_power_flows') }}
),

unioned as (
    select * from inventory_of_transmission
    union
    select * from inventory_of_generation
    union
    select * from monthly_domestic_values
    union
    select * from net_generation_capacity
    union
    select * from physical_energy_power_flows

)
select *
from unioned