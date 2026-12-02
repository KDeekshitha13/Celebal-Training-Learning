#insertion into date table taking data from the sample table 

insert into dim_date (
    date_key,
    full_date,
    year,
    month,
    day,
    hour
)
select distinct
    cast(date_format(tpep_pickup_datetime, '%Y%m%d%H') as unsigned),
    date(tpep_pickup_datetime),
    year(tpep_pickup_datetime),
    month(tpep_pickup_datetime),
    day(tpep_pickup_datetime),
    hour(tpep_pickup_datetime)
from taxi_dimension.taxi_sample_small
where tpep_pickup_datetime is not null;

#checking if inserted or not 
select * from dim_date;