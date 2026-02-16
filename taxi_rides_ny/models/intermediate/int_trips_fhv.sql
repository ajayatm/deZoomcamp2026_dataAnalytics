with fhv_tripdata as(
    select *
    from {{ ref('stg_fhv_tripdata') }}
)

SELECT count(*) from fhv_tripdata