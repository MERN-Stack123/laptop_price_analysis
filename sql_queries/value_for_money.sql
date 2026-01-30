/* == Value For Money == */
use LaptopDB;
/* == Purpose: Identify the best value laptops == */

/*
KPI's list
	1.Value for Money Score = Price / RAM
	2.Price per Inch
	3.Performance Score (CPU + RAM + GPU)
	4.Price per kg
*/

-- value for money score(price/ram)
select Company, Product, cast(round(Price_euros / Ram, 2) as decimal(10,2)) as price_per_ram
from laptops
order by price_per_ram;

-- price per inche
select Company, Product, cast(round(Price_euros / Inches, 2) as decimal(10,2)) as price_per_inches
from laptops
order by price_per_inches;

-- performance score(cpu+ram+gpu)

with scores as (						/* many way to perform same task i know it's complex but fine i did*/
select
    Company,
    Product,
    (Ram / 4.0) as ram_score,
	case 
		when CPU_company like '%i9%' or CPU_company like '%Ryzen 9%' then 9
        when CPU_company like '%i7%' or CPU_company like '%Ryzen 7%' then 7
        when CPU_company like '%i5%' or CPU_company like '%Ryzen 5%' then 5
        else 3
    end as cpu_score,
	case when GPU_company in ('ARM', 'AMD', 'Nvidia') then 5 else 1 end as gpu_score 
from laptops)

select Company, Product, (ram_score+cpu_score+gpu_score) as performance_score
from scores
order by performance_score desc;


-- price per kg  
select Company, Product, Weight, Price_euros,
cast(round((case when Weight > 0 then Price_euros/Weight else null end), 2) as decimal(10,2)) as price_per_kg
from laptops;


/*
Charts
	1.Value Index by Brand (Column Chart)
	2.Price per Inch (Column Chart)
	3.Performance vs Price (Scatter)
	4.Best Laptops Under €1000 (Table)
	5.Best Lightweight Laptops (Rank Table)
*/

-- value index by brand(column chart)
with scores as (						/* many way to perform same task i know it's complex but fine i did*/
select
    Company,
    Product,
    (Ram / 4.0) as ram_score,
	case 
		when CPU_company like '%i9%' or CPU_company like '%Ryzen 9%' then 9
        when CPU_company like '%i7%' or CPU_company like '%Ryzen 7%' then 7
        when CPU_company like '%i5%' or CPU_company like '%Ryzen 5%' then 5
        else 3
    end as cpu_score,
	case when GPU_company in ('ARM', 'AMD', 'Nvidia') then 5 else 1 end as gpu_score, Price_euros 
from laptops)

select Company, cast(round(avg((ram_score+cpu_score+gpu_score) / Price_euros), 3) as decimal(10,3)) as value_index
from scores
where Price_euros > 0
group by Company
order by value_index desc;


-- price per inches(column chart)
select Company, cast(round(avg(Price_euros/Inches), 2) as decimal(10,2)) as price_per_inches
from laptops
where Inches > 0
group by Company
order by price_per_inches;

-- performance vs price
with scores as (						/* many way to perform same task i know it's complex but fine i did*/
select
    Company,
    Product,
    (Ram / 4.0) as ram_score,
	case 
		when CPU_company like '%i9%' or CPU_company like '%Ryzen 9%' then 9
        when CPU_company like '%i7%' or CPU_company like '%Ryzen 7%' then 7
        when CPU_company like '%i5%' or CPU_company like '%Ryzen 5%' then 5
        else 3
    end as cpu_score,
	case when GPU_company in ('ARM', 'AMD', 'Nvidia') then 5 else 1 end as gpu_score, Price_euros 
from laptops)

select Company, Product, Price_euros, (ram_score+cpu_score+gpu_score) as performance
from scores
where Price_euros is not null
order by performance desc;


-- best laptop under (1000 euro)(table chart)
with scores as (						/* many way to perform same task i know it's complex but fine i did*/
select
    Company,
    Product,
    Price_euros,
    Ram,
    PrimaryStorageType,
    Weight,
    (Ram / 4.0) as ram_score,
	case 
		when CPU_company like '%i9%' or CPU_company like '%Ryzen 9%' then 9
        when CPU_company like '%i7%' or CPU_company like '%Ryzen 7%' then 7
        when CPU_company like '%i5%' or CPU_company like '%Ryzen 5%' then 5
        else 3
    end as cpu_score,
	case when GPU_company in ('ARM', 'AMD', 'Nvidia') then 5 else 1 end as gpu_score 
from laptops)

select Company,
    Product,
    Price_euros,
    Ram,
    PrimaryStorageType,
    Weight,
    (ram_score+cpu_score+gpu_score) as performance
from scores
where Price_euros <= 1000
order by performance desc;

-- best lightweght laptops(rank table)
with scores as (						/* many way to perform same task i know it's complex but fine i did*/
select
    Company,
    Product,
    Price_euros,
    Ram,
    PrimaryStorageType,
    Weight,
    (Ram / 4.0) as ram_score,
	case 
		when CPU_company like '%i9%' or CPU_company like '%Ryzen 9%' then 9
        when CPU_company like '%i7%' or CPU_company like '%Ryzen 7%' then 7
        when CPU_company like '%i5%' or CPU_company like '%Ryzen 5%' then 5
        else 3
    end as cpu_score,
	case when GPU_company in ('ARM', 'AMD', 'Nvidia') then 5 else 1 end as gpu_score 
from laptops)

select Company,
    Product,
    Price_euros,
    Ram,
    PrimaryStorageType,
    Weight,
    (ram_score+cpu_score+gpu_score) as performance,
    dense_rank() over(order by (ram_score+cpu_score+gpu_score) desc ) as rank_lightweight
from scores
where Weight < 1.5
order by rank_lightweight desc;
