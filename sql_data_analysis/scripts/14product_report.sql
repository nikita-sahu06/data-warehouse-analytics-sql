/*
==========================================================================
Product Report 
==========================================================================
Purpose:
- This report consolidates key product metrics and behaviors.
Highlights:
1. Gathers essential fields such as product name, category, subcategory, and cost.
2. Segment products by revenue to identify high-performers , Mid-range , or low-performers.
3. Aggregates product -level metrics:
- total orders
- total sales
- total quantity sold
- total customers (unique)
- lifespan (in months)
4. Calcualtes valuabele	KPI's:
- recency (months since last sale)
- average order revenue (AOR)
- average monthly revenue
==================================================================================
*/

create view  gold.report_products as

---step 1 base query : that retrieves all imp coloums-
with base_query as(
select
	f.product_key,
	f.order_number,
	f.customer_key,
	f.order_date,
	p.product_name,
	p.category,
	p.subcategory,
	f.quantity,
	p.cost,
	f.sales_amount
from gold.fact_sales as f
left join  gold.dim_products as p
on f.product_key = p.product_key
where f.order_date is not null
) 

-- step 2 aggregations of value

, product_aggregations as (
select 
	  product_key,
	  product_name,
	  category,
	  subcategory,
	  cost,
	  count(distinct order_number) as total_orders,
	  sum(sales_amount) as total_sales,
	  sum(quantity) as total_quantity,
	  count(distinct customer_key) as total_customers,
	  max(order_date) as last_order_date,
	  datediff(month, min (order_date),max(order_date)) as lifespan
from base_query
group by  product_key,
		  product_name,
		  category,
		  subcategory,
		  cost
)
-- product segmentation on the basis of sales 
select
	  product_key,
	  product_name,
	  category,
	  subcategory,
	  total_orders,
	  total_sales,
	  total_quantity,
	  total_customers,
	  last_order_date,
	  lifespan,
	  cost,
	  datediff(MONTH,last_order_date,getdate()) as recency,
	  case when total_sales >=50000 then  'high performers'
			when total_sales <50000 and total_sales>= 30000 then 'mid performers'
			else 'low performers'
			end as product_performance,
			
			-- compute average order revenue
			
       case when total_sales =0 then 0
			else total_sales /total_orders 
			  end as avg_order_revenue,


			--compute average monthly revenue
			case when lifespan = 0 then total_sales
				else total_sales/lifespan
				end as avg_monthly_revenue 

			    from product_aggregations





