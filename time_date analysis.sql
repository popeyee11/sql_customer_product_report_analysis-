use DataWarehouseAnalytics;

--total sales by year
select 
year(order_date) as order_year,
--year(order_date),
sum(sales_amount) as total_sales,
count(distinct customer_key) as total_customers,
sum(quantity) as total_quantity
from [gold].[fact_sales]
where order_date is not null
group by year(order_date)
order by year(order_date);

--total sales by month
select 
year(order_date) as order_year,
month(order_date) as order_month,
--year(order_date),
sum(sales_amount) as total_sales,
count(distinct customer_key) as total_customers,
sum(quantity) as total_quantity
from [gold].[fact_sales]
where order_date is not null
group by month(order_date),year(order_date)
order by month(order_date),year(order_date);

--same with one query using datetrunk

select 
datetrunc (month, order_date) as order_month,
--year(order_date),
sum(sales_amount) as total_sales,
count(distinct customer_key) as total_customers,
sum(quantity) as total_quantity
from [gold].[fact_sales]
where order_date is not null
group by datetrunc (month, order_date)
order by datetrunc (month, order_date);