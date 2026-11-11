
With Cte1 AS (
SELECT 
		c.customer,
        c.region,
		ROUND( SUM(nett_sales)/1000000,2) as net_sales_mln
FROM net_sales as n
join dim_customer as c
		on c.customer_code = n.customer_code
where n.fiscalyr = 2021
Group by c.customer ,c.region
order by net_sales_mln desc
)

Select 
		*,
        net_sales_mln *100 / sum(net_sales_mln) over(PARTITION BY region) as pct_share_region
from cte1 
ORDER BY region , net_sales_mln desc;
