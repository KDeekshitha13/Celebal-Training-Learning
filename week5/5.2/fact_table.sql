#fact table consists of all numerical columns which are connected to dimension tables 

create table fact_trips (
    trip_id bigint auto_increment primary key,
    date_key int,
    vendor_key int,
    pickup_zone_key int,
    dropoff_zone_key int,
    passenger_count int,
    trip_distance double,
    fare_amount double,
    tip_amount double,
    tolls_amount double,
    total_amount double,
    payment_type int,
    trip_duration_minutes double,

    foreign key (date_key) references dim_date(date_key),
    foreign key (vendor_key) references dim_vendor(vendor_key),
    foreign key (pickup_zone_key) references dim_zone(zone_key),
    foreign key (dropoff_zone_key) references dim_zone(zone_key)
);