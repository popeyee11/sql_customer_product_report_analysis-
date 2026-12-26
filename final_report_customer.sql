--dumping this all analysis query into new table so that can be easy to visual
create view gold.final_report as
with base_query as (
select
f.order_number,
f.order_date,
f.product_key,
f.sales_amount,
f.quantity,
c.customer_key,
c.customer_number,
concat(c.first_name,' ',c.last_name) as customer_name,
DATEDIFF(year,c.birthdate,GETDATE()) as age
from gold.fact_sales f
left join gold.dim_customers c
on f.customer_key=c.customer_key 
where order_date is not null),
--second cte
customer_aggregation as(
select
customer_key,
customer_number,
customer_name,
age,
count(distinct order_number) as total_order,
sum(sales_amount) as total_sales,
sum(quantity) as total_quantity,
count(distinct product_key) as total_products,
max(order_date) as last_order,
DATEDIFF(month,min(order_date),max(order_date)) as lifespan
from base_query
where order_date is not null
group by
customer_key,
customer_number,
customer_name,
age)
select
customer_key,
customer_number,
customer_name,
age,
case 
	when age < 20 then 'Below 20'
	when age between 20 and 29 then '20-29'
	when age between 30 and 39 then '30-39'
	when age between 40 and 49 then '40-49'
	else 'above 50'
end age_group,
total_order,
total_sales,
total_quantity,
total_products,
lifespan,
case
	when lifespan >=12 and total_sales > 5000 then 'VIP'
	when lifespan >=12 and total_sales <=5000 then 'Regular'
	else 'New'
end segments,
last_order,
DATEDIFF(month,last_order,GETDATE()) as months_since_last_order,
-- avg order value
case when total_sales = 0 then 0
	else total_sales / total_order
end as avg_order_value,
-- avg monthly spend
case when lifespan = 0 then total_sales
	else total_sales / lifespan
end as avg_monthly_spend
from customer_aggregation