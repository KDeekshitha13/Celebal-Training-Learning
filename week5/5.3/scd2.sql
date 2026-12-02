#changing the value of zone_name to demo_zone_v2 

insert into taxi_dimension.dim_zone
(latitude, longitude, zone_name, borough,
 effective_start, effective_end, is_current)
values
(null, null, 'demo_zone_v2', 'demo_borough',
 '2026-01-01', null, 1);