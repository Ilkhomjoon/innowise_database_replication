with customers as (
    select * from {{ ref('stg_customer') }}
),
addresses as (
    select * from {{ ref('stg_address') }}
),
cities as (
    select * from {{ ref('stg_city') }}
)

select
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.is_active,
    c.created_date,
    a.address,
    a.district,
    a.postal_code,
    city.city_name
from customers c
left join addresses a on c.address_id = a.address_id
left join cities city on a.city_id = city.city_id