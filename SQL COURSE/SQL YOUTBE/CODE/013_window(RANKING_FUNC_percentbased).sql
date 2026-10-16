-- CUME_DIST baiscs example 
select 
	orderid,
    sales,
    CUME_DIST() OVER(ORDER BY sales DESC) distribution
From orders ;


-- Percent_rank example
select 
	orderid,
    sales,
   round( PERCENT_RANK() OVER(ORDER BY sales DESC),2) distribution
From orders ;

-- find the product that falls within the hihghest 40 percent of the prices 
SELECT 
	*
FROM (
	SELECT
		product,
		price ,
		CUME_DIST() OVER(order by price DESC ) percent_distribution
	FROM products ) t
where percent_distribution <= 0.4;