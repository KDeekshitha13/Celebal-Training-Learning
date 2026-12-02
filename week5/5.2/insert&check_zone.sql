#inserting into zone table

insert into dim_zone (
    latitude,
    longitude,
    effective_start,
    is_current
)
select distinct
    latitude,
    longitude,
    '2015-01-01',
    true
from (
    select
        pickup_latitude as latitude,
        pickup_longitude as longitude
    from taxi_dimension.taxi_sample_small

    union

    select
        dropoff_latitude,
        dropoff_longitude
    from taxi_dimension.taxi_sample_small
) as locations
where latitude is not null
and longitude is not null;

#checking after insertion
select * from dim_zone;