/*========================= EDA (Exploratry Data Analysis) ==============================*/
use LaptopDB;
select * from laptops;


/* == preview data == */
select top 20 * from laptops;

/* == total rows == */
select count(*) as total_rows from laptops;

/* == total distinct brands == */
select count(distinct Company) as unique_brands from laptops;

/* == total distinct types == */
select count(distinct TypeName) as unique_Types from laptops;

/* == summary statistics == */

select
	min(Price_euros) as Min_Price,
	max(Price_euros) as Max_Price,
	cast(round(avg(Price_euros), 2) as decimal(10,2)) as Avg_Price,
	cast(round(stdev(Price_euros), 2) as decimal(10,2)) as Std_Price,
	
	min(Ram) as Min_Ram,
	max(Ram) as Max_Ram,
	cast(round(avg(Ram), 1) as decimal(10,1)) as Avg_Ram,
	cast(round(stdev(Ram), 2) as decimal(10,2)) as Std_Ram,

	min(Inches) as Min_Inches,
	max(Inches) as Max_Inches,
	cast(round(avg(Inches), 2) as decimal(10,2)) as Avg_Inches,
	cast(round(stdev(Inches), 2) as decimal(10,2)) as Std_Inches
from laptops;

/* == category level analysis == */

-- count by brand
select Company, count(*) as Laptop_Count
from laptops
group by Company
order by laptop_count desc;

-- avg price by brand
select Company, cast(round(avg(Price_euros), 2) as decimal(10,2)) as Avg_Price
from laptops
group by Company
order by Avg_Price desc;

-- count by os
select OS, count(*) as OS_Count
from laptops
group by OS
order by OS_Count desc;

-- avg price by os
select OS, cast(round(avg(Price_euros), 2) as decimal(10,2)) as Avg_Price
from laptops
group by OS
order by Avg_Price desc;



/* == cpu & gpu analysis == */

-- avg price by cpu company
select CPU_company, cast(round(avg(Price_euros), 2) as decimal(10,2)) as Avg_Price
from laptops
group by CPU_company
order by Avg_Price desc;

-- avg price by gpu company
select GPU_company, cast(round(avg(Price_euros), 2) as decimal(10,2)) as Avg_Price
from laptops
group by GPU_company
order by Avg_Price desc;

-- top 10 cpu models by avg price
select top 10 CPU_model, cast(round(avg(Price_euros), 2) as decimal(10,2)) as Avg_Price
from laptops
group by CPU_model
order by Avg_Price desc;


/* == storage analysis == */

-- avg primary storage by brand
select * from laptops;
select Company, avg(PrimaryStorage) as Avg_Primary_Storage
from laptops
group by Company
order by Avg_Primary_Storage desc;

-- storage vs price
select PrimaryStorage, cast(round(avg(Price_euros), 2) as decimal(10,2)) as Avg_Price
from laptops
group by PrimaryStorage
order by PrimaryStorage;

/* == screen & display analysis == */

-- retina vs non-retina prices
select RetinaDisplay, cast(round(avg(Price_euros), 2) as decimal(10,2)) as Avg_Price
from laptops
group by RetinaDisplay
order by Avg_Price desc;

-- avg price by screen size
select Inches, cast(round(avg(Price_euros), 2) as decimal(10,2)) as Avg_Price
from laptops
group by Inches
order by Inches desc;

/* == correlation analysis (feature impact) == */

-- price vs ram
select Ram, cast(round(avg(Price_euros), 2) as decimal(10,2)) as Avg_Price
from laptops
group by Ram
order by Ram desc;

-- price vs weight
select Weight, cast(round(avg(Price_euros), 2) as decimal(10,2)) as Avg_Price
from laptops
group by Weight
order by Weight desc;

/* == outliers == */

select * from laptops
-- top 20 most expensive laptop
select top 20 Company, Product, Price_euros
from laptops
order by Price_euros desc;

-- bottom 20 cheapest laptop
select top 20 Company, Product, Price_euros
from laptops
order by Price_euros asc;

