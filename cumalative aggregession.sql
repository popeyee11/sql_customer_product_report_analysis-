-- running total
select order_date,
total_sales,
sum(total_sales) over(order by order_date) as running_total_sales,
avg(avg_price) over(order by order_date) as moving_avg
from
(
select 
datetrunc(year,order_date) as order_date,
sum(sales_amount) as total_sales ,
avg(sales_amount) as avg_price
from gold.fact_sales
where datetrunc(year,order_date) is not null
group by datetrunc(year,order_date)
--order by datetrunc(month,order_date)
) as t

