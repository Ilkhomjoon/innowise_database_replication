with source as (
    select * from {{ source('pagila', 'category') }}
),
renamed as (
    select
        category_id,
        name as category_name,
        last_update as last_updated_at
    from source
)
select * from renamed