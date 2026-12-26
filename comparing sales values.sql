/*analyze the yearly performance of products by comparing their sales to both
the average sales performance of the product and the previous years sales */

with yearly_product_sales as (
select 
year(f.order_date) as order_year,
p.product_name,
sum(f.sales_amount) as current_sales
from gold.fact_sales f
left join gold.dim_products p
on f.product_key=p.product_key
where year(f.order_date) is not null
group by 
year(f.order_date),
p.product_name
),
yearly_analysis as(
select 
order_year,
product_name,
current_sales,
avg(current_sales) over (partition by product_name) as avg_current_sales,
current_sales-avg(current_sales) over (partition by product_name) as diff_avg,
case when current_sales-avg(current_sales) over (partition by product_name) < 0 then 'Below avg'
	 when current_sales-avg(current_sales) over (partition by product_name) > 0 then 'Above avg'
	 else 'Avg'
end as avg_change,
lag(current_sales) over(partition by product_name order by order_year) py_sales
from yearly_product_sales)
select * from yearly_analysis
--where avg_change='Above Avg'
order by product_name,order_year;