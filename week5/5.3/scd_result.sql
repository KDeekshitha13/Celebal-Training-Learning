#final result to show scd change 

select *
from taxi_dimension.dim_zone
where zone_name like 'demo_zone%'
order by zone_key;