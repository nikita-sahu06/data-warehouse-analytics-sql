--performance analysis
-- Analysing the yearly performance of products by comparing each product's saless to both its average sales performance and the previous year's sales.
WITH yearly_sales AS ( 
    select
    year(f.order_date) as order_year,
    p.product_name,
    sum(f.sales_amount) as current_sales
    from gold.fact_sales as f
    left join gold.dim_products as p
     on f.product_key = p.product_key
     where order_date is not null
     group by 
     year(f.order_date),
     p.product_name
   
)


SELECT 
order_year,
product_name,
current_sales,
-- 1. Product's average yearly sales across all recorded years
AVG(current_sales) OVER (PARTITION BY product_name) AS avg_yearly_sales,
 -- Difference from average sales
current_sales - AVG(current_sales) OVER (PARTITION BY product_name) AS diff_from_avg,
case when current_sales - AVG(current_sales) OVER (PARTITION BY product_name) >0 then 'Above avg'
     when current_sales - AVG(current_sales) OVER (PARTITION BY product_name) <0 then 'below avg'
     else 'avg' 
 end avg_change,


 -- 2. Previous year's sales for the same product
LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) AS prev_year_sales,
-- Year-over-Year (YoY) difference
 current_sales - LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) AS yoy_change,
 case 
 when current_sales - LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) >0 then 'increase'
 when current_sales - LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) <0 then 'decrease'
 else 'no change'
 end difference_in
FROM yearly_sales

ORDER BY 
   product_name,
   order_year



