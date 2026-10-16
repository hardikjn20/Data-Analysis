
--  FINANCIAL TABLE 

# PROFIT
select * , (revenue - budget) as profit from financials;

# Currency COnversion to INR { using IF}
select * ,
	if (currency = "USD" , revenue*94 , revenue) as Revenue_INR 
from financials;

# Unit COnversion to MIllions {using CASE} 
Select * ,
	CASE 
		WHEN unit = "Thousands" THEN Revenue_INR/1000
        WHEN unit = "Billions" THEN Revenue_INR * 1000
        WHEN unit = "Millions" THEN Revenue_INR
	END as Revenue_mln 
From financials;

/* 
the upper not work as the col Revenue_INR not exist in database it is temporary col  it can run by using original 
revenue col but i need it on INR only 
we can do it using Subquery or CTE
*/


-- SUBQUERY ( for Revenue_INR and Revenue_mln )
select *,
		CASE 
			When unit = "Thousands" then Revenue_INR/1000
            when unit = "Billions" then Revenue_INR*1000
            Else Revenue_INR
		END as Revenue_MLN
From (
	Select * ,
			if(currency = "USD" , revenue*94 , revenue) as Revenue_INR
	From financials
) as Subquery_table;


-- CTE 
WITH currencyConversion AS (
	select *,
			if(currency = "INR" , revenue/94 , revenue) as Revenue_USD
	from financials
)
Select * ,
		CASE 
			When unit = "Thousands" then Revenue_USD/1000
            when unit = "Billions" then Revenue_USD*1000
            Else Revenue_USD
		END as Revenue_MLN
FROM currencyConversion;


-- COMBINING ALL 4  COLUMNS IN a querry (CTE)

-- Phase 1: Handle all Currency Conversions
WITH BaseCurrencies AS (
    SELECT *,
           -- Calculate INR base
           IF(currency = 'USD', revenue * 94, revenue) AS Revenue_INR,
           
           -- Calculate USD base
           IF(currency = 'INR', revenue / 94, revenue) AS Revenue_USD
    FROM financials
)

-- Phase 2: Handle all Unit Conversions (Millions)
SELECT *,
       -- Scale INR to Millions
       CASE 
           WHEN unit = 'Thousands' THEN Revenue_INR / 1000
           WHEN unit = 'Billions' THEN Revenue_INR * 1000
           ELSE Revenue_INR
       END AS Revenue_INR_MLN,

       -- Scale USD to Millions
       CASE 
           WHEN unit = 'Thousands' THEN Revenue_USD / 1000
           WHEN unit = 'Billions' THEN Revenue_USD * 1000
           ELSE Revenue_USD
           END AS Revenue_USD_MLN

FROM BaseCurrencies;