select
    city_name,
    count(customer_id) as total_customers
from {{ ref('dim_customer') }}
group by 1
order by 2 desc