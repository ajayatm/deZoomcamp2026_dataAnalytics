
  
  create view "taxi_rides_ny"."dev"."int_trips_unioned__dbt_tmp" as (
    with green_tripdata as(
    select *
    from "taxi_rides_ny"."dev"."stg_green_tripdata"
),
yellow_tripdata as(
    select * from "taxi_rides_ny"."dev"."stg_yellow_tripdata"
),
trips_unioned as(
    select * from green_tripdata
    union all
    select * from yellow_tripdata
)

SELECT * from trips_unioned
  );
