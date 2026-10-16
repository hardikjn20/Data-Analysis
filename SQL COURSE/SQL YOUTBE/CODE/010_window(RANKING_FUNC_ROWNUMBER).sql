 -- ROW_NUMBER
 select 
	orderID,
    orderdate,
    sales,
    ROW_NUMBER() OVER(order by sales DESC) as Row_Num
FROM orders;

-- RANK()
select 
	orderID,
    orderdate,
    sales,
    RANK() OVER(order by sales DESC) as Row_rank
FROM orders;

-- DENSE_RANK()
select 
	orderID,
    orderdate,
    sales,
    DENSE_RANK() OVER(order by sales DESC) as Row_denserank
FROM orders;

-- COMBINATIO OF ALL
select 
	orderID,
    orderdate,
    sales,
    RANK() OVER(order by sales DESC) as Row_rank,
    ROW_NUMBER() OVER(ORDER BY sales DESC) as Row_num,
    DENSE_RANK() OVER(ORDER BY sales DESC) as Row_denseRank    
FROM orders;


-- REAL PROJECT USE CASE

# (q1) find the top highest sales for each product
SELECT
	*
FROM (
	SELECT
		orderID,
		productID,
		sales,
		ROW_NUMBER() OVER(PARTITION BY productID ORDER BY sales DESC) RankbyProduct
	From orders)t 
WHERE RankbyProduct = 1 ;

# (q2) find the lowest two customers based on on their total sales
select 
	*
FROM (
	Select 
		customerid,
	   sum(sales) as  total_sales,
	   ROW_NUMBER() OVER(ORDER BY Sum(sales)) Rank_customer
	From orders
	GROUP BY customerid ) t
where Rank_customer <= 2;

# (q3) assign unique IDs to the rows of the OrderArchive table
SELECT
ROW_NUMBER() OVER(ORDER BY OrderID , orderdate) as UniqueID ,
 orders_archive.*
FROM orders_archive;

# (q4) identify duplicates rows in table orders_archive and return a clean result without duplicates
SELECT
	* 
from (
	SELECT
		ROW_NUMBER() OVER(PARTITION BY orderid ORDER BY creationtime DESC) rn,
		orders_archive.* 
	FROM orders_archive) t
WHERE rn = 1;