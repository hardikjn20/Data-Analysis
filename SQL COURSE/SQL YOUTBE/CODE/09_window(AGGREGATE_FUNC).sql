/* COUNT
Q1
-- find the total no of orders
-- Addtionalyy proivde detsils such as orderID, orderdate
-- find total no of order for each customer
*/
SELECT
	OrderId,
    orderdate,
	customerid,
    Count(*) OVER() totalorders,
    Count(*) OVER(PARTITION BY customerid) total_order_for_customer
From orders;

/*
Q2 
-- find total no of customers
-- and all provide customerdetials
-- find total no of scores for customer
*/
SELECT
	*,
    COUNT(*) OVER() TotalCustomer,
    count(score) OVER() TotalScore
from customers;

/* DUPLICATE CHECK (COUNT USECASE)
Q3 check whether the table ' orders'and 'orders_archieve contains any duplicate rows
*/
SELECT
	orderid,
    Count(*) OVER(PARTITION BY orderid) chkPkey
FROM orders;

SELECT
	orderid,
    Count(*) OVER(PARTITION BY orderid) chkPkey  # contain duplicate pkey
FROM orders_archive;

-- only getitng duplcate rows 
SELECT
	* from
    (
SELECT
	orderid,
    Count(*) OVER(PARTITION BY orderid) chkPkey  # contain duplicate pkey
FROM orders_archive ) t
Where chkPkey > 1 ;


/* SALES
-- find the totalsales acroos all orders
-- and the total sales for each product
-- additionally provide details such orderID, orderDate
*/
SELECT
	orderID,
    OrderDate,
    ProductID,
    SUM(sales) OVER() as total_sales,
    SUM(sales) OVER(PARTITION BY ProductID) as total_sales_by_productID
FROM Orders;

-- find the percentage contribution of each product sales to totalSales
SELECT
	orderid,
    sales,
    sum(sales) OVER() as total_sales,
   Round(CAST(Sales as Float) / sum(sales) OVER() * 100,2) percent_contribution
From Orders;


/* AVERAGE
-- find the avgsales acroos all orders
-- and the average sales for each product
-- additionally provide details such orderID, orderDate
*/
SELECT
	orderID,
    OrderDate,
    ProductID,
    Avg(sales) OVER() as Avg_sales,
    Avg(sales) OVER(PARTITION BY ProductID) as Avg_sales_by_productID
FROM Orders;
    
/*
-- find avg socres of customers
-- provide details cusotmerID and last name 
*/
Select 
	customerID,
    LastName,
    Score, 
    Avg(coalesce(Score,0)) OVER() as Avg_customer_score
From customers;

-- find all  the orders where sales are higher than the average sales acroos all orders
SELECT
	*
FROM (
	SELECT
		Orderid,
		productid,
		Sales,
		Avg(sales) OVER() as Avg_sales
	From Orders ) t
where sales > Avg_sales ;


/* MIN & MAX
-- find high and low sales of all orders 
-- find highest and lowest sales for each product
-- provide details orderID,OrderDate
*/
SELECT
	orderID,
    orderDate,
    productID,
    sales,
    min(sales) Over() as Min_sales,
    max(sales) Over() as Max_sales,
    min(sales) Over(PARTITION BY productID) as Min_sales_byProduct,
    max(sales) Over(PARTITION BY productID) as Max_sales_byProduct
From orders;
 
-- SHOW the employee who have the highest salaries
SELECT 
		*
From ( 
	SELECT
		*,
		MAx(salary) OVER() Highest_salary
	From Employees ) t
where salary = Highest_salary; 

-- find the deviation of each sales from both the min and max sales amount 
SELECT
	orderID,
    productID,
    orderDate,
    Sales,
    sales - MIN(sales) OVER() Deviation_from_Min,
    Max(sales) OVER() - sales Deviation_from_Max
FROM orders;


/* RUNNING AND ROLLING TOTAL
-- find the moving avg of sales for each product overtime
*/
SELECT
	orderID,
    productID,
    orderDate,
    Sales,
	AVG(sales) OVER(PARTITION BY productID) Avg_by_product,
	AVG(sales) OVER(PARTITION BY productID ORDER BY orderDate ) MovingAvg_by_product,
	AVG(sales) OVER(PARTITION BY productID ORDER BY orderDate ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING ) RollingAvg_by_product
    From orders;