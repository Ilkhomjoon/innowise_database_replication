select
    f.category_name,
    sum(datediff(hour, r.rental_date, r.return_date)) as total_rental_hours
from {{ ref('dim_film') }} f
join {{ ref('stg_inventory') }} i on f.film_id = i.film_id
join {{ ref('stg_rental') }} r on i.inventory_id = r.inventory_id
where r.return_date is not null
group by 1
order by 2 desc