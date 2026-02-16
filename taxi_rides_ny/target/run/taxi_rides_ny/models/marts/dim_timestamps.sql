
  
  create view "taxi_rides_ny"."dev"."dim_timestamps__dbt_tmp" as (
    with trips_unioned as (
    select * from "taxi_rides_ny"."dev"."int_trips_unioned"
),

time_stamps as (select distinct pickup_datetime, pickup_location_id as time_stamp from trips_unioned)

select count(*) from time_stamps
  );
