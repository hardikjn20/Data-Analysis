                        # CTE PROJECT
                        
# 1) STANDALONE CTE {defined & used independently does not depend on other CTE or Queries }
# 2) MULTIPLE STANDALONE CTE 
# 3) NESTED CTE


-- STEP 1] find the total sales per cusomter
-- STEP 2] find the last order date for each customer 
-- STEP 3] Rank customer based on total Sales per Cusomter 
-- STEP 4] Segment cusomter based on their total sales

-- CTE
WITH CTE_Total_Sales as 
(
	SELECT
		customerid, 
		SUM(sales) as Total_Sales
	FROM orders 
	GROUP BY customerid 
) ,
CTE_last_order as
(
	SELECT
		customerid,
		MAX(orderDate) as last_order
	FROM orders
	GROUP BY customerid 
),
CTE_Cusotmer_rank as
(
	SELECT 
		customerid,
		Total_sales,
        RANK() OVER(ORDER BY Total_sales DESC) as customer_rank
	From CTE_Total_sales
),
CTE_Customer_segment as 
(
	SELECT 
		customerid,
		Total_sales,
		CASE 
			WHEN Total_sales > 100 THEN 'HIGH'
			WHEN Total_sales > 50 THEN 'MEDIUM'
            ELSE 'LOW'
		END as customer_segment
    From CTE_Total_sales
)

-- Main query 
SELECT 
	c.customerid, c.firstname, c.lastname, 
    cts.Total_Sales, clo.last_order, ccr.customer_rank,
    ccs.customer_segment
    
From customers as c
LEFT JOIN CTE_Total_Sales as cts
on cts.customerid = c.customerid
LEFT JOIN CTE_last_order as clo
on clo.customerid = c.customerid
LEFT JOIN CTE_Cusotmer_rank as ccr
on ccr.customerid = c.customerid
LEFT JOIN CTE_Customer_segment as ccs
on ccs.customerid = c.customerid ;




# Recursive CTE 

-- Q1 generate a Sequence of numbers from 1 to 20


With RECURSIVE Series as (
	-- ANCHER query
	Select 
	1 as my_number
	UNION ALL 

	-- Recursive query
	Select
	my_number + 1
	From Series
	Where my_number < 20 
) 

-- Main query
Select * from Series;


