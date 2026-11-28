# Stored Procedue for get top n products in each divison by their quantitiy sold

WITH cte1 as (
SELECT
		p.division,
        p.product,
        sum(s.sold_quantity) as total_qty
From fact_sales_monthly as s
JOIN dim_product as p
		on p.product_code = s.product_code
where fiscal_year = 2021
GROUP BY p.product , p.division
), 

cte2 as (
SELECT 
		*,
        DENSE_RANK() over(PARTITION BY division order by total_qty desc) as dns_rnk
from cte1
)

SELECT * from cte2 where dns_rnk <= 3

/* stored procedure 

DROP PROCEDURE get_top_n_products_per_divison_by_qtysold;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_top_n_products_per_divison_by_qtysold`(
	in_fiscal_year INT,
    in_top_n int
)
BEGIN
		WITH cte1 as (
				SELECT
						p.division,
						p.product,
						sum(s.sold_quantity) as total_qty
				From fact_sales_monthly as s
				JOIN dim_product as p
					on p.product_code = s.product_code
				where fiscal_year = in_fiscal_year
				GROUP BY p.product , p.division
					), 
		cte2 as (
				SELECT 
						*,
						DENSE_RANK() over(PARTITION BY division order by total_qty desc) as dns_rnk
				from cte1
			)
SELECT * from cte2 where dns_rnk <= in_top_n;
END
*/