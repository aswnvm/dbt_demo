with bike as (
    select 
        start_station_id,
        replace(start_station_name, '"', ' ') as start_station_name,
        replace(start_lat, '"', ' ') as start_lat,
        start_lng
    from
        {{ source('demo', 'bike') }}
    where ride_id != 'ride_id'
)

select * from bike