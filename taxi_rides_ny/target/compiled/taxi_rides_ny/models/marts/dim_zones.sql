with taxi_zone_lookup as (
    select * from "taxi_rides_ny"."dev"."taxi_zone_lookup"
)

select count(*) from taxi_zone_lookup