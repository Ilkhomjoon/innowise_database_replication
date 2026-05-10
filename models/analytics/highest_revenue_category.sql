select
    f.category_name,
    sum(r.total_revenue) as total_revenue
from {{ ref('dim_film') }} f
join {{ ref('stg_inventory') }} i on f.film_id = i.film_id
join {{ ref('fact_rental') }} r on i.inventory_id = r.inventory_id
group by 1
order by 2 desc
limit 1