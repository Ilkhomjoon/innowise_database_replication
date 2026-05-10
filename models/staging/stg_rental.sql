with source as (
    select * from {{ source('pagila', 'rental') }}
),
renamed as (
    select
        rental_id,
        cast(rental_date as timestamp) as rental_date,
        inventory_id,
        customer_id,
        cast(return_date as timestamp) as return_date,
        staff_id,
        last_update as last_updated_at
    from source
)
select * from renamed