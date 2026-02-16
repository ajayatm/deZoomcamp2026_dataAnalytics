
  
  create view "taxi_rides_ny"."dev"."month_rev_per_zone__dbt_tmp" as (
    with trips_unioned as (
    select * from "taxi_rides_ny"."dev"."int_trips_unioned"
),

rev_per_zone as (
    select zone as pickup_zone,
           EXTRACT(YEAR FROM pickup_datetime) as rev_year,
           taxi_color,
           sum(total_amount) as total_revenue
    from trips_unioned, "taxi_rides_ny"."dev"."taxi_zone_lookup"
    where pickup_location_id = locationid
    group by pickup_zone, rev_year, taxi_color
)

select * from rev_per_zone where rev_year = 2020 and taxi_color = 'green' order by total_revenue desc
  );
