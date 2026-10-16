-- FInd the total sales across all orders
Select 
	sum(sales) as total_sales
From Orders;

-- FInd the total sales across for each product
Select 
	ProductID,
	sum(sales) as total_sales
From Orders
GROUP BY ProductID;

-- FInd the total sales for each product, additionally provide details such orderID and orderDate
SELECT
	productid,
    orderid,
    orderdate,
    sum(sales) OVER(PARTITION BY ProductID) as total_sales 
FROM orders ;