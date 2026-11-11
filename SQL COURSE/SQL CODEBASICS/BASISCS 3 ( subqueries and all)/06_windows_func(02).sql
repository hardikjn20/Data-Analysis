# show 2 top expenses in each category
With cte1 as 
(
SELECT 
	*,
    ROW_NUMBER() over(PARTITION BY category order by amount desc) as rn,
    RANK() over(PARTITION BY category order by amount desc) as rnk,
    DENSE_RANK () over(PARTITION BY category order by amount desc) as dens_rank
from expenses )

Select * from cte1 where dens_rank <= 2  