/* == Price Drivers(most important) == */

/* == Purpose: Understand what increases laptop price == */
/*
KPI's list
	1.Avg Price by RAM 
	2.Avg Price by Storage Type (SSD/HDD) 
	3.Avg Price by CPU Brand 
	4.Avg Price by Screen Size 
	5.Avg Price Touch vs Non-Touch
*/

-- avg price by ram
select Ram, cast(round(avg(Price_euros), 2) as decimal(10,2)) as avg_price
from laptops
group by Ram
order by Ram;

-- avg price by storage type(SSD/HDD)

select case 
		when PrimaryStorageType like '%SSD%' or upper(PrimaryStorageType) like '%FLASH%' then 'SSD' 
		when PrimaryStorageType like '%HDD%' then 'HDD'
		else 'Other'
		end as storage_type,
	cast(round(avg(Price_euros), 2) as decimal(10,2)) as avg_price
from laptops
group by case 
		when PrimaryStorageType like '%SSD%' or upper(PrimaryStorageType) like '%FLASH%' then 'SSD' 
		when PrimaryStorageType like '%HDD%' then 'HDD'
		else 'Other'
		end;

-- avg price by cpu brand
select CPU_company as cpu_brands, cast(round(avg(Price_euros), 2) as decimal(10,2)) as avg_price
from laptops
group by CPU_company
order by avg_price desc;

-- avg price by screen size
select Inches as screen_size, cast(round(avg(Price_euros), 2) as decimal(10,2)) as avg_price
from laptops
group by Inches
order by Inches;

-- avg price touch vs non-touch
select case
	when Touchscreen >0 then 'Touch' else 'Non-Touch'
	end as touch_type,
cast(round(avg(Price_euros), 2) as decimal(10,2)) as avg_price
from laptops
group by case
	when Touchscreen >0 then 'Touch' else 'Non-Touch'
	end
order by avg_price;

/*
Charts
	1.Price vs RAM (Scatter) 
	2.Price vs Weight (Scatter)
	3.Price vs Screen Size (Scatter)
	4.Price by Storage Type (Clustered Column) 
	5.Price Trends Across Screen Sizes (Line Chart)
	6.Resolution × Price (Heatmap)
	7.Price by CPU Brand (Boxplot)
*/

-- price vs ram(scatter)
select Ram, Company, Product, Price_euros as Price 
from laptops
where Price_euros is not null and Ram is not null;

-- price vs weight(scatter)
select Weight, Company, Product, Price_euros as Price 
from laptops
where Price_euros is not null and Weight is not null;

-- price vs screen size
select Inches, Company, Product, Price_euros as Price 
from laptops
where Price_euros is not null and Inches is not null;

-- price by storage type(clustered column)
select PrimaryStorageType as storage_type, Price_euros as Price 
from laptops
where Price_euros is not null and PrimaryStorageType is not null;

-- price trends across screen size(line charts)
select Inches as screen_size, Price_euros as price
from laptops
order by Inches;

-- resolution * price(heatmap)
select Screen as screen_resolution, Price_euros as Price
from laptops
order by Price desc;

-- price by cpu brands(boxplot)
select CPU_company as cpu_brands, Price_euros as price
from laptops;