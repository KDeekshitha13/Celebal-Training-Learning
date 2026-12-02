#initially there is no zone_name in the table
#insert the demo value as 'demo_zone_v1'

insert into taxi_dimension.dim_zone
(latitude, longitude, zone_name, borough,
 effective_start, effective_end, is_current)
values
(null, null, 'demo_zone_v1', 'demo_borough',
 '2025-01-01', '2025-12-31', 0);