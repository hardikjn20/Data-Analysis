/* 
q) Generate report for
-- top markets
-- top products
-- top customers

for a given fy by netsales
*/

/* 
STEPS :
-- 1) pre invoice discount coln to our main query
--2) AS IT TAKING LONG TIME TO PROCESS NOW TIME TO OPTIMIZE PERFORMANCE
*/

/* FOR NET SALES
-- we have to gross price - pre invoice deduct ==> net invoice sales
			  net invoice sales - post invoice deduct  ==> net sales	
*/ 
  
SELECT 
		s.date, p.product, p.variant, s.sold_quantity,
        pre.pre_invoice_discount_pct as pre_invoice,
        ROUND((gp.gross_price * s.sold_quantity),2) as total_gross_price
FROM fact_sales_monthly AS s
JOIN dim_product AS p
		ON p.product_code = s.product_code
JOIN fact_gross_price as gp
		ON  gp.product_code = s.product_code 
		AND gp.fiscal_year = get_fiscal_year(s.date)
JOIN fact_pre_invoice_deductions as pre
		ON pre.customer_code = s.customer_code
        AND pre.fiscal_year = get_fiscal_year(s.date)
WHERE    
		get_fiscal_year(date) = 2021    # calendar date to fiscal by adding four month 
		 
ORDER BY date asc 
LIMIT 10000 


/* get fiscal_year function

DROP FUNCTION get_fiscal_year;
CREATE DEFINER=`root`@`localhost` FUNCTION `get_fiscal_year`(calendar_date DATE) RETURNS int
    DETERMINISTIC
BEGIN
	DECLARE fiscal_year INT;
    SET fiscal_year = Year(date_add(calendar_date, INTERVAL 4 Month));
	RETURN fiscal_year;
END
*/