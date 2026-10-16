-- Rank each order based on their sales from high to low , Additonally provude details such as order id , order date
SELECT
	orderID,
    orderDate,
    Sales,
    RANK() OVER(order by sales DESC) as Ranksales
FROM orders;

-- Rank Customer based on their total sales
Select 
	customerID,
	sum(sales) as total_sales,
    Rank() OVER(order by Sum(sales) DESC) as Rank_cusotmers
From orders 
Group by customerID;