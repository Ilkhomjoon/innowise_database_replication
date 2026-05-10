select
    fa.actor_id,
    fa.first_name,
    fa.last_name,
    count(fa.film_id) as children_movies_count
from {{ ref('int_film_actor_bridge') }} fa
join {{ ref('dim_film') }} f on fa.film_id = f.film_id
where f.category_name = 'Children'
group by 1, 2, 3
order by 4 desc