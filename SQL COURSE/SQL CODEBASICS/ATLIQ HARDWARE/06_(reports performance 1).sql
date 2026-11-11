/* 
q) Generate reprot for
-- top markets
-- top products
-- top customers

for a given fy by netsales
*/

/* 
STEPS : 
-- 1) pre invoice discount coln to our main query
-- 2) AS IT TAKING LONG TIME TO PROCESS NOW TIME TO OPTIMIZE PERFORMANCE
*/

/*  AS FILtER FUNCTION tAKING LONG TIME and over all query taking  8sec
# using 1st method creating dim_date table
as we are calling repeatedely get_fiscal_year function which taking so time 
so  WE WILL CREATE A LOOKLUP TABLE AS ( dim_date Table )
*/	

SELECT 
		s.date, p.product_code,
        p.product, p.variant, s.sold_quantity,
        pre.pre_invoice_discount_pct as pre_invoice,
        ROUND((gp.gross_price * s.sold_quantity),2) as total_gross_price
FROM fact_sales_monthly AS s
JOIN dim_product AS p
		ON p.product_code = s.product_code
JOIN dim_date as dt
		ON dt.calendar_date = s.date
JOIN fact_gross_price as gp
		ON  gp.product_code = s.product_code 
		AND gp.fiscal_year = dt.fiscal_year
JOIN fact_pre_invoice_deductions as pre
		ON pre.customer_code = s.customer_code
        AND pre.fiscal_year = dt.fiscal_year
WHERE    
		dt.fiscal_year = 2021    # calendar date to fiscal by adding four month 
		                  
LIMIT 10000 ;             
