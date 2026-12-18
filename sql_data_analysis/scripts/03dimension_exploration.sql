--EXPLORE THE DIMENSIONS

-- exploring all the countries where customers come from --

SELECT 
	DISTINCT country 
FROM gold.dim_customers

--EXPLORE ALL THE PRODUCT CATEGORIES --
SELECT 
	DISTINCT category , subcategory, product_name
from gold.dim_products
order by  1, 2, 3