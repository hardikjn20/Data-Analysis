# Total amount = 65800

-- full window 
SELECT 
		* ,
        amount * 100 / sum(amount) over () as pct_total
from expenses
ORDER BY category;

 -- as per category
 Select 
       *,
       amount * 100 / sum(amount) over(Partition by category) as pct_category 
From expenses ;


-- CUMULATIVE SUM 
SELECT
		*,
        Sum(amount) OVER (PARTITION BY category ORDER BY date ) as Cum_Sum
FROM expenses;
