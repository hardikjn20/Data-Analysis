/* 
STEPS : 
-- 1) pre invoice discount coln to our main query
-- 2) AS IT TAKING LONG TIME TO PROCESS NOW TIME TO OPTIMIZE PERFORMANCE { by make new col in fact_sales_monthly }
-- 3) getting net inovcie sales { created a view of pre invocie disocunt   }
*/

/* 
-- AS FILtER FUNCTION tAKING LONG TIME 
# using 2nd method creating fiscal year colmn in fact_sales_monthly table

-- as query getting long we want it to {store virtual for further use }  
--> we make view first me maken sales_pre_inv_disc view for my easiness
--> then i use the view and deduct discount from gross total sales to get net inovice sales
--> then i got inovice sales 
--> then i made  view for sales_post_inv_disc for my easiness
--> then i use the view and deduct the discpunt from net invocie sales to get net sales
--_ AT FINAL I MADE A VIEW WHICHHAVE NET SALES CALUCALTED FINALLY 
*/	


select * from net_sales