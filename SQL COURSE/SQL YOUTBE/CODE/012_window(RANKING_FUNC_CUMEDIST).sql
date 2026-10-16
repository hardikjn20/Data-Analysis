-- CUME_DIST baiscs example 
select 
	orderid,
    sales,
    CUME_DIST() OVER(ORDER BY sales DESC) distribution
From orders ;