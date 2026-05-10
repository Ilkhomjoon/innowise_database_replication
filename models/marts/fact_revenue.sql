select 
    payment_id, 
    customer_id, 
    rental_id, 
    staff_id, 
    cast(payment_date as date) as date_key, 
    amount as revenue_amount
from {{ ref('stg_payment') }}