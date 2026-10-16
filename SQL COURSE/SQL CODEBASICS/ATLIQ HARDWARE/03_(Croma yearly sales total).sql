/*
q3) Generate a yearly report for croma India Where there are two columns 

-- FISCAL year 
-- Total Gross Sales amount in that year from Croma 
*/

SELECT
    gp.fiscal_year,
    ROUND(SUM((s.sold_quantity * gp.gross_price)),2) as total_quantity
FROM fact_sales_monthly AS s
JOIN fact_gross_price AS gp 
	ON gp.product_code = s.product_code
	AND gp.fiscal_year = get_fiscal_year(s.date)
where customer_code = 90002002
Group BY  1

