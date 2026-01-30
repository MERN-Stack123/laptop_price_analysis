/* == Dashboard: Laptop Prices & Specifications == */

/* == Navigation: Buttons → Overview → Brand Insights → Feature Insights → Price Drivers → Value For Money == */

/* == Section: Overview(Home) == */
/* == Purpose: High-level market summary == */
/*
KPI's list
	1.Total Laptop Models
	2.Total Brands
	3.Average Price
	4.Min Price
	5.Max Price
	6.Price Range
*/

-- high level market price
use LaptopDB;
select * from laptops;

-- total models
select count(*) as total_models
from laptops;

-- total brands
select count(distinct Company) as total_brands
from laptops;

-- avg price (eur)
select format(avg(Price_euros), 'c', 'en-IE') as avg_price_euro
from laptops;

-- min price (euro)
select format(min(Price_euros), 'c', 'en-IE') as min_price_euro
from laptops;

-- max price (euro)
select format(max(Price_euros), 'c', 'en-IE') as max_price_euro
from laptops;

-- price range (euro)
select format(max(Price_euros) - min(Price_euros), 'c', 'en-IE') as price_range_euro
from laptops;

/*
Charts
	1.Avg Price by Brand (Bar Chart)
	2.Models Count by Brand (Treemap/Bar)
	3.Price Distribution (Histogram)
	4.Price Boxplot by Brand
	5.CPU Brand Share (Donut)
*/

-- avg price by brands(bar)
select Company as Brands, cast(round(avg(Price_euros), 2) as decimal(10,2)) as Avg_Price
from laptops
group by Company
order by Avg_Price desc;

-- models count by brand(treemap)
select Company as brand, count(*) as model_count
from laptops
group by Company
order by model_count desc;

-- Price distribution(histogram) here i am taking bin_width = 500
select cast(floor(Price_euros/500) * 500 as int) as bin_start, count(*) as frequency
from laptops
group by cast(floor(Price_euros/500) * 500 as int)
order by bin_start asc;
	
-- Price by Brand (Boxplot)
select Company as Brand, Price_euros as Price
from laptops;

-- CPU Brand Share (Donut)
select CPU_Company as cpu_brand, count(*) as total
from laptops
group by CPU_Company
order by total desc;





