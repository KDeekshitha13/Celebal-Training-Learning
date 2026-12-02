#inserting into fact table

insert into fact_trips (
    date_key,
    vendor_key,
    pickup_zone_key,
    dropoff_zone_key,
    passenger_count,
    trip_distance,
    fare_amount,
    tip_amount,
    tolls_amount,
    total_amount,
    payment_type,
    trip_duration_minutes
)
select
    cast(date_format(t.tpep_pickup_datetime, '%Y%m%d%H') as unsigned),
    v.vendor_key,
    p.zone_key,
    d.zone_key,
    t.passenger_count,
    t.trip_distance,
    t.fare_amount,
    t.tip_amount,
    t.tolls_amount,
    t.total_amount,
    t.payment_type,
    timestampdiff(
        second,
        t.tpep_pickup_datetime,
        t.tpep_dropoff_datetime
    ) / 60.0
from taxi_dimension.taxi_sample_small t
join dim_vendor v
    on t.VendorID = v.vendor_id
join dim_zone p
    on t.pickup_latitude = p.latitude
   and t.pickup_longitude = p.longitude
join dim_zone d
    on t.dropoff_latitude = d.latitude
   and t.dropoff_longitude = d.longitude
join dim_date dt
    on dt.date_key = cast(
        date_format(t.tpep_pickup_datetime, '%Y%m%d%H') as unsigned
    )
where t.tpep_pickup_datetime is not null
and t.tpep_dropoff_datetime is not null;

#checking after insertion
select * from fact_trips;