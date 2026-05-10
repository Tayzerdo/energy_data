with source as (
    select * from {{ ref('raw_country_codes') }}
),

renamed as (
    select 
        name as country_name,
        "alpha-2" as country_alpha2_code,
        "alpha-3" as country_alpha3_code,
        region,
        "sub-region" as sub_region_name
    from source
)

select *
from renamed