with source as (
    select * from {{ source('pagila', 'actor') }}
),
renamed as (
    select
        actor_id,
        first_name,
        last_name,
        last_update as last_updated_at
    from source
)
select * from renamed