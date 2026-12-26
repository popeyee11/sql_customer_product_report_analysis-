create view gold.product_report as
with base_query as(
select
f.order_number,
f.order_date,
f.customer_key,
f.sales_amount,
f.quantity,
p.product_key,
p.product_name,
p.category,
p.subcategory,
p.cost
from gold.fact_sales f
left join gold.dim_products p
on f.product_key=p.product_key),

product_aggregations as(
select
product_key,
product_name,
category,
subcategory,
cost,
DATEDIFF(MONTH,min(order_date), max(order_date)) as lifespan,
max(order_date) as last_sale_date,
count(distinct order_number) as total_orders,
count(distinct customer_key) as total_customers,
sum(sales_amount) as total_sales,
sum(quantity) as total_quantity_sold,
round(avg(cast(sales_amount as float) / nullif(quantity,0)),1) as avg_selling_price
from base_query
group by 
product_key,
product_name,
category,
subcategory,
cost)

select
product_key,
product_name,
category,
subcategory,
cost,
lifespan,
last_sale_date,
DATEDIFF(month,last_sale_date,getdate()) as recency_in_months,
total_orders,
total_customers,
total_sales,
case 
	when total_sales > 50000 then 'High-Performer'
	when total_sales >=10000 then 'Mid-Range'
	else 'Low-Performer'
end as Product_segments,
total_quantity_sold,
avg_selling_price,

--avg order revenue
case 
	when total_orders = 0 then 0
	else total_sales / total_orders
end as avg_order_revenue,

--avg monthly revenue
case
	when lifespan = 0 then 0
	else total_sales / lifespan
end as avg_monthly_revenue
from product_aggregations