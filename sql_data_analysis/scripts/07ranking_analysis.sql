--ranking analysis

--which 5 products generate the high revenue 

select 
    top 5
        p.product_key,
        p.product_name,
        sum (f.sales_amount) as total_revenue
    from gold.fact_sales as f
        left join gold.dim_products as p
        on p.product_key = f.product_key
    group by p.product_key,
             p.product_name 
    order by total_revenue desc

    --by different methods
    
select *
from (
        select
        p.product_name,
        sum (f.sales_amount) as total_revenue,
        ROW_NUMBER() over (order by sum(f.sales_amount) desc) as rank_products
        from gold.fact_sales as f
        left join gold.dim_products as p
        on p.product_key = f.product_key
        group by p.product_name) as t
 where rank_products <=5




-- what are the five worst performing products in terms of sales?
select 
     top 5
        p.product_key,
        p.product_name,
        sum (f.sales_amount) as total_revenue
    from gold.fact_sales as f
        left join gold.dim_products as p
        on p.product_key = f.product_key
    group by p.product_key,
             p.product_name 
    order by total_revenue asc