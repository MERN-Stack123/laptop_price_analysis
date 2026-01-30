/* == Section: Brand Insights == */
/* == Purpose: Compare brands from price, weight, and performance perspective == */

/*
KPI's list
	1.Top 3 Most Expensive Brands
	2.Top 3 Most Affordable Brands
	3.Brand with Highest Model Count
	4.Brand with Lightest Average Weight
	5.Brand with Most Powerful GPU
*/

/* == Add Brand Filter Slicer → Company (multi-select) == */

-- top 3 most expensive brands
select top 3 Company, cast(round(avg(Price_euros), 2) as decimal(10,2)) as Avg_Price
from laptops
group by Company
order by Avg_Price desc;

-- top 3 most affortable brands
select top 3 Company, cast(round(avg(Price_euros), 2) as decimal(10,2)) as Avg_Price
from laptops
group by Company
order by Avg_Price asc;

-- brand with highest model count
select top 1 Company as brand, count(*) as model_count
from laptops
group by Company
order by model_count desc;

-- brand with lightest avg weight
select top 1 Company as brand, cast(round(avg(Weight), 2) as decimal(10,2)) as lightest_avg_weight
from laptops
group by Company
order by lightest_avg_weight;

-- brand with most powerful gpu to know about ranking of gpu like rtx->gtx->mx->... take help of web
select top 1 
    Company as brand,
    GPU_model,
    (case 
        when GPU_model like '%RTX%' then 6
        when GPU_model like '%GTX%' then 5
        when GPU_model like '%MX%'  then 4
        when GPU_model like '%Radeon%' then 3
        when GPU_model like '%Iris%' then 2
        when GPU_model like '%UHD%' or GPU_model like '%HD%' then 1
        else 0
    end) as powerful_gpu
from laptops
order by powerful_gpu desc;

/*
Charts
	1.Avg Price by Brand (Column Chart)
	2.Avg Weight by Brand (Line Chart)
	3.Models per Brand (Bar Chart)
	4.Price Boxplot – Brand Wise
	5.Brand × Avg RAM (Clustered Bar)
*/
/* == charts == */
select * from laptops;
-- avg price by brands(column chart)
select Company as Brands, cast(round(avg(Price_euros), 2) as decimal(10,2)) as Avg_Price
from laptops
group by Company
order by Avg_Price desc;

-- avg weight by brand(line chart)
select Company as Brands, cast(round(avg(Weight), 2) as decimal(10,2)) as Avg_Weight
from laptops
group by Company
order by Avg_Weight desc;

-- model per brand(bar chart)
select Company as Brands, count(*) as model_count
from laptops
group by Company
order by model_count desc;

-- price brand wise (boxplot)
select Company, Price_euros from laptops;

-- brand × avg ram(clustered bar)
select Company as Brands, avg(Ram) as Avg_Ram
from laptops
group by Company
order by Avg_Ram desc;

