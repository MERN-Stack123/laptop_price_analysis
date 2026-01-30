/*================================= data handaling =====================================*/
use LaptopDB;


/*================================= checking data types of columns =====================================*/
select 
    column_name, 
    data_type,
    character_maximum_length AS max_length
from 
    information_schema.columns
where 
    table_name = 'laptops';

/*================================= change data type into required type =====================================*/

alter table laptops
alter column Ram smallint;

exec sp_help 'laptops';


/*================================= fix decimal places =====================================*/

alter table laptops alter column Weight decimal(10,2);
alter table laptops alter column Inches decimal(10,1);
alter table laptops alter column Price_euros decimal(10,2);
alter table laptops alter column CPU_freq decimal(10,1);


/*================================= count number of null values =====================================*/

select count(*) as total_null_values from laptops where Weight is null;


/*================================= total null values in each columns =====================================*/

select 
    sum(case when Company is null then 1 else 0 end) as company_null_count,
    sum(case when Product is null then 1 else 0 end) as prduct_null_count,
    sum(case when TypeName is null then 1 else 0 end) as typename_null_count,
    sum(case when Inches is null then 1 else 0 end) as inces_null_count,
    sum(case when Ram is null then 1 else 0 end) as ram_null_count,
    sum(case when OS is null then 1 else 0 end) as os_null_count,
    sum(case when Weight is null then 1 else 0 end) as weight_null_count,
    sum(case when Price_euros is null then 1 else 0 end) as priceeuros_null_count,
    sum(case when Screen is null then 1 else 0 end) as screen_null_count,
    sum(case when ScreenW is null then 1 else 0 end) as screenweight_null_count,
    sum(case when ScreenH is null then 1 else 0 end) as screenheight_null_count,
    sum(case when Touchscreen is null then 1 else 0 end) as touchscreen_null_count,
    sum(case when IPSpanel is null then 1 else 0 end) as ipspanel_null_count,
    sum(case when RetinaDisplay is null then 1 else 0 end) as retinadisplay_null_count,
    sum(case when CPU_company is null then 1 else 0 end) as cpucompany_null_count,
    sum(case when CPU_freq is null then 1 else 0 end) as cpufrequency_null_count,
    sum(case when CPU_model is null then 1 else 0 end) as cpumodel_null_count,
    sum(case when PrimaryStorage is null then 1 else 0 end) as primarystorage_null_count,
    sum(case when SecondaryStorage is null then 1 else 0 end) as secondarystorage_null_count,
    sum(case when PrimaryStorageType is null then 1 else 0 end) as primarystoragetype_null_count,
    sum(case when SecondaryStorageType is null then 1 else 0 end) as secondarystoragetype_null_count,
    sum(case when GPU_company is null then 1 else 0 end) as gpucompany_null_count,
    sum(case when GPU_model is null then 1 else 0 end) as gpumodel_null_count
from laptops;

/*================================= Market Overview & Pricing KPI's =====================================*/
select * from laptops;



