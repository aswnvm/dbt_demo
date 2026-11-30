with cte as (
    select 
        *
    from
        {{ ref('fact_trip') }} t
        left join {{ ref('daily_weather') }} w
        on t.trip_date = w.daily_weather
)

select * from cte