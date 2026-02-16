
  
  create view "taxi_rides_ny"."dev"."dim_payment_types__dbt_tmp" as (
    with trips_unioned as (
    select * from "taxi_rides_ny"."dev"."int_trips_unioned"
),

paytypes as (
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
 as payment_type_desc from trips_unioned
)

select * from paytypes
  );
