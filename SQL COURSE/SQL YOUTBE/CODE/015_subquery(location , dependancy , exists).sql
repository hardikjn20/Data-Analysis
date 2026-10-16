# FROM { used as temporary table for the main query}

-- 1) find the products that have a price higgher than the avg price of all prodycts 
Select 
	productid,
    product,
    price
FROM (
	SELECT
		 productid,
		 price,
         product,
		 AVG(price) over() Avg_price
	from products ) t
where price > Avg_price;

-- 2) rank cusotmers based on their total amount of sales
SELECT
	*,
    RANK() OVER(ORDER BY total_sales DESC) customer_rank
FROM (
    SELECT 
		customerID,
		SUM(sales) total_sales   
	FROM orders
	GROUP BY customerid ) t ;

    
# SELECT ( used to aggregate data side by side with main query data ,allowing for data commparision )

-- 1) show the productID , product names , prices , and the total number of orders
SELECT
	productid,
    product,
    price,
    (Select count(orderid) from orders ) as total_orders
from 
	products;
    
    
# JOIN (used to prepare (filter or aggregate) before joining it with other table)

-- 1) show all cusotmer details and find the total orders of each customer
SELECT
	*
FROM customers as c
LEFT JOIN ( 
	Select 
		customerid,
		count(orderid) as TotalOrders  
	FROM orders 
	GROUP BY customerID ) o 
on c.customerid = o.customerid ;


# WHERE (used for complex filtering logic and makes query more flexibe and dynamic 

 -- find the products that have a price higher than the ag price of all products 
 SELECT
	productid,
    price,
    (SELECT AVG(price) from products) as Avg_price
FROM products
WHERE price > ( select 
				AVG(price) from products);
                
-- show the details of orders made by cusotmer in germany  
SELECT
	*
FROM orders 
where  customerid 
IN 
	(Select customerid from customers
	where country = "germany");


# ANY / ALL  operator in where 

-- find female employee whose salaries are greater than the salary of any male employee
SELECT 
	*
FROM employees
WHERE gender = 'F' 
and salary > ANY( SELECT salary FROM employees where gender = 'M');

-- find female employee whose salaries are greater than the salary of all male employee
SELECT 
	*
FROM employees
WHERE gender = 'F' 
and salary > ALL ( SELECT salary FROM employees where gender = 'M');



# CORRELATED AND NON CORELATED SUBQUERY

-- show all the cusotmers detsils and find the total orders of each cusomter

-- NON corelation 
Select 
	*
FROM customers c
left join ( 
			SELECT
				customerid,
                count(customerid)
			From orders 
            GROUP BY customerid
            ) t
on c.customerid = t.customerid ;

-- CORRELATED
SELECT
	*,
	( SELECT count(*) from orders o where o.customerid = c.customerid ) totalSales
From customers c;



# EXISTS 

-- show the details of orders made by cusotmers in germany
SELECT
	*
FROM orders o
WHERE EXISTS (
				SELECT
					*
				FROM customers  c
                where country = 'Germany' 
                AND  o.customerid = c.customerid )