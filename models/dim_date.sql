
with source_data as (
    select
        to_timestamp(
            trim(replace(STARTED_AT, '"', ''))
        ) as started_at
    from {{ source("demo", "bike") }}
    where STARTED_AT not in ('"starttime"', 'starttime')
),

cte as (
    select
        started_at,
        date(started_at) as date_started_at,
        hour(started_at) as hour_started_at,
        {{ get_day_type('started_at') }} as day_type,
        {{ get_season('started_at') }} as season_of_year
    from source_data
)

select * from cte
