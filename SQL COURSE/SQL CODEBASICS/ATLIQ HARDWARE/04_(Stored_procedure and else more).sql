 # multiple customer code for a single cusotmer 
Select * from dim_customer 
where customer LIKE "%amazon%" and market = "india" ;

/*
q) Create a stored Proc that can determine the market badge baed on the following logic:
-- if total sold Quantity > 5 million that market is considered GOLD else it it SILVER 

input --> market , fiscal_year
output --> market_badge
*/
Select 
	sum(s.sold_quantity) as total_sold_quantity,
    c.market
from fact_sales_monthly s
JOIN dim_customer c 
on s.customer_code = c.customer_code
where get_fiscal_year(s.date) = 2021
GROUP BY 2;