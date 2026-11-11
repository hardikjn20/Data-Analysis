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