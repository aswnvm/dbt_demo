with trips as (
    select 
        RIDE_ID ,
        date(to_timestamp(trim(replace(STARTED_AT, '"', ' ')))) as trip_date,
        START_STATION_ID,
        END_STATION_ID,
        replace(USER_TYPE, '"', '') as USER_TYPE,
        TRIP_DURATION as trip_duration_seconds
    from
        {{ source('demo', 'bike') }}
    where ride_id != 'ride_id' and STARTED_AT != '"starttime"' and STARTED_AT != 'starttime'
)


select * from trips