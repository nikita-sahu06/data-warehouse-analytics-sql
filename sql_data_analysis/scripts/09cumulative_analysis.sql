--cumulative analysis
-- calculate the totla sales per month and the running total of sales over time
select 
order_date,
total_sales,
sum(total_sales) over ( order by order_date) as  running_total_sales
from
	(
	select
	datetrunc(year,order_date) as order_date,
	sum(sales_amount) as total_sales
	from gold.fact_sales
	where order_date is not null
	group by datetrunc(year,order_date)
	)t