# VIEWS

-- find the running total of sales for each month 
CREATE VIEW V_Monthly_Summary AS (
	SELECT
		month(OrderDate) as order_month,
		SUM(sales) as total_sales,
        COUNT(orderid) as total_orders,
        sum(quantity) as total_quantity
	From orders
	GROUP BY month(orderdate)
);

SELECT 
	order_month,
    total_sales,
    SUM(total_sales) OVER(order by order_month) as RunningTotal
FROM V_Monthly_Summary


