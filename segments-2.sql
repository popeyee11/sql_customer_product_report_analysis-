with customer_overall as (
select
c.customer_key,
sum(f.sales_amount) as total_spending,
min(order_date) as first_order,
max(order_date) as last_order,
datediff(month,min(order_date),max(order_date)) as lifespan
from gold.fact_sales f
left join gold.dim_customers c
on f.customer_key=c.customer_key
group by c.customer_key)

select segments,
count(*) as total_customers
from(
select 
total_spending,
lifespan,
case
	when lifespan >=12 and total_spending > 5000 then 'VIP'
	when lifespan >=12 and total_spending <=5000 then 'Regular'
	else 'New'
end segments
from customer_overall) t
group by segments
order by total_customers desc
