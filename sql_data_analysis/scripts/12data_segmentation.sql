--data segmentation
--segment products into cost ranges and count how many products fall into each segment
with product_seegmentation as(
	select
	product_key,
	product_name,
	cost,

		case when cost >=0 And cost<500 then 'low cost item'
		 when cost >=500 And cost<1000 then 'average cost item'
		 when cost >=1000 And cost<1500 then 'medium cost item'
		 when cost >=1500 And cost<2000 then 'high cost item'
		else 'luxery cost item'
		end as cost_categories
	from gold.dim_products
	)

	select 
	cost_categories,
	count(product_key) as total_products
	from product_seegmentation
	group by cost_categories
	order by total_products desc;


	--group customers into three segments based on their spending behavior:
	-- vip - customers with at least 12 month of history and spending  more than $5000
	--regular - customers with at least 12 month of history and spending $5000 or less
	-- new customers with a lifespan less than 12 months.\
	--and find the total no. of customer by each group
	with customer_spending as (
	select
	c.customer_key,
	sum(
	f.sales_amount) as total_spending,
	min(f.order_date) as firstorder,
	max(f.order_date) as lastorder,
	datediff(month,min(order_date),max(order_date))         as lifespan

	from gold.fact_sales as f
	left join gold.dim_customers as c
	on c.customer_key = f.customer_key 
	group by c.customer_key

	)
	select 
	customer_label,
	count(customer_key)

	from
	(
			select 
			customer_key,
			total_spending,
			lifespan,
	
			case when lifespan >= 12 and total_spending > 5000 then 'vip'

			when lifespan >= 12 and total_spending<=5000then 'regular'
			else 'new'
			end customer_label
	
			 from customer_spending
			 ) t
	 group by customer_label
	 
