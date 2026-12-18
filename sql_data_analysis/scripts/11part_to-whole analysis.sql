--part to whole analysis
--which categories contribute the most to overall sales?
with categories_contribution as
(
select
p.category,
sum(f.sales_amount) as total_sales
from gold.fact_sales as f
left join gold.dim_products as p 
on p.product_key = f.product_key
group by p.category

)
select 
category,
total_sales,
sum(total_sales) over() as overall_sales,
concat(round((cast(total_sales as float )/sum(total_sales) over ())*100 ,2),'%')as percentage_of_total

from categories_contribution
order by total_sales desc