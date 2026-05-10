with source as (
    select * from {{ source('pagila', 'payment') }}
),
renamed as (
    select
        payment_id,
        customer_id,
        staff_id,
        rental_id,
        amount,
        cast(payment_date as timestamp) as payment_date
    from source
)
select * from renamed