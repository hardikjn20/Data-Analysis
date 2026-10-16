/* 
q2) GROSS MONTHLY TOTAL_SALES report for croma 
- MOnth
-Total gross sales amount to Croma India This month 
*/

SELECT
	s.date,
    ROUND(SUM((gp.gross_price*s.sold_quantity)),2)  as total_gross_price_product
FROM fact_sales_monthly as s
JOIN fact_gross_price as gp    
	ON gp.product_code = s.product_code 
    AND gp.fiscal_year = get_fiscal_year(s.date)
WHERE s.customer_code  = 90002002 
GROUP BY 1; 


/* 
q3) GROSS MONTHLY TOTAL_SALES report for amazon and market "INDIA"  (have multiple code)
- MOnth
-Total gross sales amount to Croma India This month 
*/
SELECT
	s.date,
    ROUND(SUM((gp.gross_price*s.sold_quantity)),2) as total_gross_price_product
FROM fact_sales_monthly as s
JOIN fact_gross_price as gp
	ON gp.product_code = s.product_code 
    AND gp.fiscal_year = get_fiscal_year(s.date)
WHERE s.customer_code  In (90002008,90002016)
GROUP BY 1;

