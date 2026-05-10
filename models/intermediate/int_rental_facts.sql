with rentals as (
    select * from {{ ref('stg_rental') }}
),
payments as (
    select * from {{ ref('stg_payment') }}
)

select
    r.rental_id,
    r.rental_date,
    r.inventory_id,
    r.customer_id,
    r.return_date,
    r.staff_id,
    count(p.payment_id) as total_payments,
    coalesce(sum(p.amount), 0) as total_revenue
from rentals r
left join payments p on r.rental_id = p.rental_id
group by 1, 2, 3, 4, 5, 6