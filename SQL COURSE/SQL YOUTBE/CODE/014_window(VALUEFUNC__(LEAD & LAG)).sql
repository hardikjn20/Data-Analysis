# VALUE FUNCTION

/*  Time series analysis

-- ANALYZE the month-over-month performance by finding the % change in sales between
the cureent and previous month 
*/
SELECT 
	*,
	Round(CAST((current_month_Sales - previous_month_sales)as Float)/previous_month_sales * 100 , 2) as mom_percent_change
FROM
( SELECT
    MONTH(orderdate) as order_month,
    sum(sales) as current_month_Sales,
    LAG(sum(sales)) OVER(ORDER BY MONTH(orderdate)) as previous_month_sales
From orders
GROUP BY month(orderdate)
) t ;

/* Cusotmer retention analysis

-- in order to analyze cusotmer loyality,
rank cusotmer based on the avg days between their orders
*/
select 
    customerid,
    AVG(days_unitl_nextOrder) as avg_days,
    RANK() OVER(ORDER BY coalesce(AVG(days_unitl_nextOrder),99999)) as rank_avg
FROM (
	Select 
		orderid,
		customerid,
		orderdate as Current_order,
		LEAD(orderdate) OVER(PARTITION BY customerid  ORDER BY orderdate) as Next_order ,
		datediff(LEAD(orderdate) OVER(PARTITION BY customerid  ORDER BY orderdate) ,orderdate ) as days_unitl_nextOrder
	From orders ) t
GROUP BY customerid ;

-- find the lowest and highest sales for each product
SELECT 
	orderid,
    productid,
    sales,
    FIRST_VALUE(sales) OVER(PARTITION BY productid ORDER BY sales) as lowestSales,
    LAST_VALUE(sales) OVER(PARTITION BY productid ORDER BY sales 
						  ROWS BETWEEN CURRENT ROW and UNBOUNDED FOLLOWING) as highestSales
from orders;