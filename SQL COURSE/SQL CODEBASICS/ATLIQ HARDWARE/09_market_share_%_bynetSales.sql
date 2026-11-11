# bar chart report for Fy = 2021 for top 10 markets by % net sales 

WITH cte1 as (
SELECT 
				c.customer,
				ROUND( SUM(nett_sales)/1000000,2) as net_sales_mln
FROM net_sales as n
join dim_customer as c
		on c.customer_code = n.customer_code
where n.fiscalyr = 2021
Group by c.customer
order by net_sales_mln desc 
)

Select 
		*,
	net_sales_mln * 100 / sum(net_sales_mln) Over() as pct
From cte1