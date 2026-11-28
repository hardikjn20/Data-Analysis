# Retrive the top 2 markets in every region by their gross amount in fy = 2021
with cte1 as (
select
		s.product_code,
        s.customer_code,
		ROUND((gp.gross_price * s.sold_quantity),2) AS total_gross_price
from fact_sales_monthly as s
Join fact_gross_price as gp
		on gp.fiscal_year = s.fiscal_year
        and gp.product_code = s.product_code
where s.fiscal_year = 2021
),
cte2 as (
Select 	
		c.market,
        c.region,
		Round(sum(total_gross_price)/1000000,2) as gross_sales_mln
 from cte1 as c1
 join dim_customer as c
		on c.customer_code = c1.customer_code
Group by c.market , c.region
order by gross_sales_mln desc
),
cte3 as (
Select * ,
		DENSE_RANK () over( partition by region order by gross_sales_mln desc ) as dns_rank
from cte2
)
Select * from cte3 where dns_rank <= 2 

