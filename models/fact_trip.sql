with trips as (
    select 
        RIDE_ID ,
        date(to_timestamp(trim(replace(start_time, '"', ' ')))) as trip_date,
        START_STATION_ID,
        END_STATION_ID,
        RIDER_TYPE,
        TRIP_DURATION as trip_duration_seconds
    from
        {{ source('demo', 'bike') }}
    where ride_id != 'ride_id' and start_time != '"starttime"' and start_time != 'starttime'
)


select * from trips