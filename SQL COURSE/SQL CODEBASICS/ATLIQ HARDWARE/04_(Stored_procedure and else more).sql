 # multiple customer code for a single cusotmer 
Select * from dim_customer 
where customer LIKE "%amazon%" and market = "india" ;

/*
q) Create a stored Proc that can determine the market badge baed on the following logic:
-- if total sold Quantity > 5 million that market is considered GOLD else it it SILVER 

input --> market , fiscal_year
output --> market_badge
*/

/* store procedure 
DROP PROCEDURE get_market_badge;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_market_badge`(
	IN in_market VARCHAR(45),
	IN in_fiscal_year YEAR,
	OUT out_badge VARCHAR(45)
)
BEGIN
	
	DECLARE total_qty int DEFAULT 0;
    
    # set default value 
    if in_market = "" then
		set in_market = "india";
	END IF ;
    
    # retrive total qty for a given market + fy
    Select 
		sum(s.sold_quantity) into total_qty
	from fact_sales_monthly s
	JOIN dim_customer c 
		on s.customer_code = c.customer_code
	where 
		get_fiscal_year(s.date) = in_fiscal_year
        and c.market = in_market
	GROUP BY c.market;
    
    # determine market badge
    IF total_qty > 5000000 then
		set out_badge = "GOLD" ;
	else 
		Set out_badge = "SILVER";
	END IF ;
        
END

*/


Select 
	sum(s.sold_quantity) as total_sold_quantity,
    c.market
from fact_sales_monthly s
JOIN dim_customer c 
on s.customer_code = c.customer_code
where get_fiscal_year(s.date) = 2021
GROUP BY 2;