with source as (
    select * from {{ source('pagila', 'customer') }}
),
renamed as (
    select
        customer_id,
        store_id,
        first_name,
        last_name,
        email,
        address_id,
        activebool as is_active_bool,
        cast(create_date as date) as created_date,
        active as is_active,
        last_update as last_updated_at
    from source
)
select * from renamed