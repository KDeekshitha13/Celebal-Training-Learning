#inserting into vendor table 

insert into dim_vendor (vendor_id)
select distinct VendorID
from taxi_dimension.taxi_sample_small
where VendorID is not null;

#checking after insertion 
select * from dim_vendor;