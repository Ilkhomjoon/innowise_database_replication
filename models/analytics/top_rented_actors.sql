select
    fa.actor_id,
    fa.first_name,
    fa.last_name,
    count(r.rental_id) as total_rentals
from {{ ref('int_film_actor_bridge') }} fa
join {{ ref('stg_inventory') }} i on fa.film_id = i.film_id
join {{ ref('fact_rental') }} r on i.inventory_id = r.inventory_id
group by 1, 2, 3
order by 4 desc