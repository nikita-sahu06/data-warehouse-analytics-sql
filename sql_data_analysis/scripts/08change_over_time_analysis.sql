-- change over time trends
-- analyzing sales performance over time in years

select
YEAR(order_date) as years,
sum(sales_amount) as total_sales,
count(distinct(customer_key)) as total_customers,
sum(quantity) as total_quantity
from gold.fact_sales
where order_date is not null
group by year(order_date)
order by year(order_date)