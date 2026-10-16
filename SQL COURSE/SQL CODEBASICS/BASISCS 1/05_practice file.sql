# Q Print Profit % for all the movies 

select * from financials;

-- USING CTE 
with find_profit as (
		select * ,
			(revenue-budget) as Profit 
        from financials
)
select * ,
		Profit*100/budget as Profit_percentage
from find_profit;

-- simple way
select * ,
		(revenue-budget) as Profit,
        (revenue-budget)*100 / budget as Profit_pct
from financials;