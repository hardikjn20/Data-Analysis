/* 
 q1) need a report for " CROMA PRODUCT WISE SALES REPORT FOR FY = 2021 "
  reprot should have 
 - Month
 - product name
 - variant
 - sold quantity
 - gross price total
 - gross price per item
 
 as atliq hardware fiscal year start from spetember 
 and 
 9,10,11 --> Q1
 12,1,2 --> Q2
 3,4,5 --> Q3
 6,7,8 --> Q4
 */
 
 /* MY steps
1) i made a user defined function for "fiscal_year"
2) i made a user defined function for "quarter"
 */
 

 -- first find croma cusotmer code 
 select 
	customer_code,
    customer
from dim_customer 
where customer like "%croma%";

	
SELECT 
		s.date, 
        p.product, p.variant, s.sold_quantity,
        gp.gross_price,
        ROUND((gp.gross_price * s.sold_quantity),2) as total_gross_price
FROM fact_sales_monthly AS s
JOIN dim_product AS p
		ON p.product_code = s.product_code
JOIN fact_gross_price as gp
		ON  gp.product_code = s.product_code 
		AND gp.fiscal_year = get_fiscal_year(s.date)
WHERE 
		s.customer_code = 90002002  
		AND get_fiscal_year(date) = 2021    # calendar date to fiscal by adding four month 
		 
ORDER BY date asc 
LIMIT 10000; 