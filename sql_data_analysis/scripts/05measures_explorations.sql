--measure explorations


-- Find the Total sales
SELECT 
SUM(sales_amount ) as total_sales
from gold.fact_sales

-- Find how many items are sold
SELECT 
SUM(quantity ) as total_quantity
from gold.fact_sales

-- Find the average sellling price 
SELECT 
avg( price) as average_selling_price
from gold.fact_sales

-- Find the Total numbers of Orders
SELECT 
count(distinct(order_number))as total_orders
from gold.fact_sales

-- Find the Total numbers of products
SELECT 
count(distinct(product_name)) as total_products
from gold.dim_products

-- Find the Total numbers of customers
SELECT 
count(distinct(customer_key)) as total_customer
from gold.dim_customers

-- Find the Total numbers of customers that has placed an order
SELECT 
count(distinct(customer_key)) as total_customer
from gold.fact_sales


--Generate a report that shows all the key metrics of the business
SELECT 'Total Sales' as measure_name,SUM(sales_amount ) as measure_value from gold.fact_sales
union all
SELECT 'Total quantity' as measure_name,SUM(quantity ) as measure_value from gold.fact_sales
union all
SELECT 'Average Price' as measure_name,AVG(price) as measure_value from gold.fact_sales
union all
SELECT 'Total  no. of Orders' as measure_name,count(distinct(order_number)) as measure_value from gold.fact_sales
union all
SELECT 'Total no. of products' as measure_name,count(product_name) as measure_value from gold.dim_products
union all
SELECT 'Total no. of customers' as measure_name,count(customer_key) as measure_value from gold.dim_customers