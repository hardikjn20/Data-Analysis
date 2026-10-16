-- NTILE FUNCTION EXAMPLE
SELECT
	orderid,
    sales,
    NTILE(1) OVER(ORDER BY sales DESC) OneBucket,
    NTILE(2) OVER(ORDER BY sales DESC) TwoBucket,
    NTILE(3) OVER(ORDER BY sales DESC) ThreeBucket
FROM orders;


-- REAL USECASE IS DATA SEGEMANTION OF RDATA ANALYSIST

# (Q1) segment all orders into 3 categories : high , medium and low sales
select 
	*,
    CASE 
		when buckets = 1 Then 'HIGH'
        when buckets = 2 then 'MEDIUM'
        ELSE 'LOW'
	END as categories
FROM (
SELECT
	orderid,
    sales,
    NTILE(3) OVER(ORDER BY sales DESC) buckets 
FROM orders ) t ;