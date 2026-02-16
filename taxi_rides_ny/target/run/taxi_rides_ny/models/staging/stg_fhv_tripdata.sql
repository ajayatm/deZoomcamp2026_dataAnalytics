
  
  create view "taxi_rides_ny"."dev"."stg_fhv_tripdata__dbt_tmp" as (
    select 
    cast (dispatching_base_num as text) as dispatching_base_num,
    cast (pickup_datetime as timestamp) as pickup_datetime,
    cast (dropOff_datetime as timestamp) as dropoff_datetime,
    cast (PUlocationID as integer) as pickup_location_id,
    cast (DOlocationID as integer) as dropoff_location_id,
    cast (SR_Flag as text) as sr_flag,
    cast (Affiliated_base_number as text) as affiliated_base_number,
    'fhv' as taxi_color

from "taxi_rides_ny"."prod"."fhv_tripdata"
where dispatching_base_num is not null
  );
