select count(*) as total_trips
from fact_trips;

select count(*) as total_dates
from dim_date;

select count(*) as total_vendors
from dim_vendor;

select count(*) as total_zones
from dim_zone;