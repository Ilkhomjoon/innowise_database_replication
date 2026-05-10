with actors as (
    select * from {{ ref('stg_actors') }}
),
films as (
    select * from {{ ref('stg_films') }}
),
film_actors as (
    select * from {{ ref('stg_film_actor') }}
)

select
    fa.actor_id,
    fa.film_id,
    a.first_name,
    a.last_name,
    f.title as film_title
from film_actors fa
left join actors a on fa.actor_id = a.actor_id
left join films f on fa.film_id = f.film_id