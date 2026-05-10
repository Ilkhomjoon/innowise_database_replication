with raw_dates as (
    select distinct cast(rental_date as date) as date_day from {{ ref('stg_rental') }}
    union
    select distinct cast(payment_date as date) as date_day from {{ ref('stg_payment') }}
)

select
    date_day,
    extract(year from date_day) as year,
    extract(month from date_day) as month,
    extract(day from date_day) as day,
    extract(dayofweek from date_day) as day_of_week
from raw_dates
where date_day is not null