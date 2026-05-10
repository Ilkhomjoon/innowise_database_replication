with source as (
    select * from {{ source('pagila', 'film') }}
),
renamed as (
    select
        film_id,
        title,
        description,
        release_year,
        language_id,
        rental_duration,
        rental_rate,
        length as duration_minutes,
        replacement_cost,
        rating,
        last_update as last_updated_at
    from source
)
select * from renamed