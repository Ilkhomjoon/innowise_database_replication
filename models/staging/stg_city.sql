with source as (
    select * from {{ source('pagila', 'city') }}
),
renamed as (
    select
        city_id,
        city as city_name,
        country_id,
        last_update as last_updated_at
    from source
)
select * from renamed