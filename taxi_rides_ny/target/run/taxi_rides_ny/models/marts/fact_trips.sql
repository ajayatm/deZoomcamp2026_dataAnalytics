
  
  create view "taxi_rides_ny"."dev"."fact_trips__dbt_tmp" as (
    /*
- One row per trip, with trip_id as the primary key, trip_id needs to be unique.
- find a way to enrich payment_type so that it has same meaning across all 3 datasets (yellow, green, fhv)
*/
with trips_unioned as (
    select * from "taxi_rides_ny"."dev"."int_trips_unioned"
),

payment_types as (
    select distinct payment_type,
         
case
    when payment_type = 0 then 'Flex Fare Trip'
    when payment_type = 1 then 'Credit Card'
    when payment_type = 2 then 'Cash'
    when payment_type = 3 then 'No Charge'
    when payment_type = 4 then 'Dispute'
    when payment_type = 5 then 'Unknown'
    when payment_type = 6 then 'Voided Trip'
end
 as payment_type_desc
    from trips_unioned
),

trips as (
    select md5(concat(
                vendor_id, '|', 
                pickup_datetime::text, '|', 
                dropoff_datetime::text, '|', 
                pickup_location_id::text, '|', 
                dropoff_location_id::text, '|', 
                trip_distance::text)) as 
        trip_id,
        vendor_id,
        rate_code_id,
        pickup_location_id,
        dropoff_location_id,
        pickup_datetime,
        dropoff_datetime,
        store_and_fwd_flag,
        passenger_count,
        trip_distance,
        trip_type,
        fare_amount,
        extra,
        mta_tax,
        tip_amount,
        tolls_amount,
        ehail_fee,
        improvement_surcharge,
        total_amount,
        payment_type_desc
    from trips_unioned, payment_types
    where trips_unioned.payment_type = payment_types.payment_type
)

select * from trips
  );
