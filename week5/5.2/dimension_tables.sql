#first dimension table which describes about date that are year,month,day and hour
create table dim_date (
    date_key int primary key,
    full_date date,
    year int,
    month int,
    day int,
    hour int
);

#second dimension table describes about vendor details like key,id and name
create table dim_vendor (
    vendor_key int auto_increment primary key,
    vendor_id int unique,
    vendor_name varchar(100)
);

#third dimension table describes about zone like longitude,latitude,zone_name,etc
create table dim_zone (
    zone_key int auto_increment primary key,
    latitude double,
    longitude double,
    zone_name varchar(100),
    borough varchar(100),
    effective_start date,
    effective_end date,
    is_current boolean default true
);