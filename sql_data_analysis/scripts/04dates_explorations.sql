--EXPLORING THE DATES

-- FINDING THE DATE OF THE FIRST AND THE LAST ORDER and SHIPPING DATE
SELECT 
MIN (order_date) as first_order_date,
MAX (order_date) as last_order_date ,
MIN (shipping_date) as first_shipping_date,
MAX (shipping_date) as last_shipping_date,
DATEDIFF(year,MIN (order_date),MAX (order_date))AS order_range_years
FROM gold.fact_sales

--finding the youngset and the oldest customer in our dataset
SELECT 
MIN (birthdate ) as oldest_birthdate,
DATEDIFF(year, MIN(birthdate), GETDATE()) AS oldest_age,
MAX(birthdate) as youngest_birthdate,
DATEDIFF(year, MAX(birthdate), GETDATE()) AS oldest_age
FROM gold.dim_customers



--name of the oldest customer and youngest cusstomer 

                SELECT 
                    CONCAT([first_name], ' ', [last_name]) AS full_name,
                    [birthdate]
                FROM 
                    gold.dim_customers
                WHERE 
                    [birthdate] = (
                            SELECT 
                            MIN([birthdate])
                            FROM gold.dim_customers    )

    union
    
         (
                SELECT Top 1
                CONCAT([first_name], ' ', [last_name]) AS full_name,
                [birthdate]
            FROM 
                gold.dim_customers
            WHERE 
                [birthdate] = (
                        SELECT 
                        max([birthdate])
                        FROM gold.dim_customers)
                        
         )