/* == Feature Insights == */
/* == Purpose: Explore features like RAM, CPU, GPU, Storage, Screen == */
/*
KPI's list
	1.Avg RAM
	2.Avg Screen Size
	3.Avg Weight 
	4.Most Common CPU Brand 
	5.Most Common GPU Brand
*/

/*
Filter
	1.RAM Category
	2.CPU Brand
	3.GPU Brand
	4.OS Type
*/

-- avg ram
select cast(round(avg(Ram), 2) as decimal(10,2)) as avg_ram
from laptops;

-- avg screen size
select cast(round(avg(Inches),2) as decimal(10,2)) as avg_screen_size
from laptops;

-- avg weight
select cast(round(avg(Weight), 2) as decimal(10,2)) as avg_weight
from laptops;

-- most common cpu brands
select top 1 CPU_company as common_brands, count(*) as brand_count 
from laptops
group by CPU_company
order by brand_count desc;

-- most common gpu brand
select top 1 GPU_company as common_brands, count(*) as brand_count 
from laptops
group by GPU_company
order by brand_count desc;

/*
Charts
	1.RAM Distribution (Pie/Bar) 
	2.CPU Brand Distribution (Donut) 
	3.GPU Brand Distribution (Bar) 
	4.OS Market Share (Pie) 
	5.Resolution Type wise Price (Column Chart) 
	6.Screen Size vs Price Trend (Line Chart) 
	7.Weight Distribution (Histogram)
*/
-- ram distribution(pie/bar)
select Ram, count(*) as models_count
from laptops
group by Ram
order by Ram;

-- cpu brand distribution(donut)
select CPU_company, count(*) as models_count
from laptops
group by CPU_company
order by models_count desc;

-- gpu brand distribution(bar)
select GPU_company, count(*) as models_count
from laptops
group by GPU_company
order by models_count desc;

-- os market share(pie)
select OS as operating_system, count(*) as models_count
from laptops
group by OS
order by models_count desc;

-- resolution type wise price(column chart)
select Screen as screen_resolution_type, 
	cast(round(avg(Price_euros), 2) as decimal(10,2)) as avg_price
from laptops
group by Screen
order by avg_price desc;

-- screen size vs price trend(line chart)
select Inches as screen_size, cast(round(avg(Price_euros), 2) as decimal(10,2)) as avg_price
from laptops
group by Inches
order by Inches desc;

-- weight distibution(histogram)
select cast(floor(Weight*10)/10 as int) as bin_start, count(*) as frequency
from laptops
group by cast(floor(Weight*10)/10 as int)
order by bin_start;
