select 
    rental_id, 
    cast(rental_date as date) as date_key, 
    inventory_id, 
    customer_id, 
    staff_id, 
    total_payments, 
    total_revenue
from {{ ref('int_rental_facts') }}