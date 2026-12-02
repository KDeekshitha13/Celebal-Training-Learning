#considering whole taxi dataset is consuming more time and incorrect results so i am taking 10000 records only

create table taxi_dimension.taxi_sample_small as
select *
from taxi_sample.taxi_table
limit 10000;