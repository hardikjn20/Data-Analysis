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
-- after all optimization time come to 2 to 3 secs 
*/	



/* net_sales view

DROP VIEW net_sales;
CREATE ALGORITHM = UNDEFINED DEFINER = `root` @`localhost` SQL SECURITY DEFINER VIEW `net_sales` AS
SELECT
    `sales_post_inv_disc`.`date` AS `date`,
    `sales_post_inv_disc`.`fiscalyear` AS `fiscalyr`,
    `sales_post_inv_disc`.`customer_code` AS `customer_code`,
    `sales_post_inv_disc`.`market` AS `market`,
    `sales_post_inv_disc`.`product_code` AS `product_code`,
    `sales_post_inv_disc`.`product` AS `product`,
    `sales_post_inv_disc`.`variant` AS `variant`,
    `sales_post_inv_disc`.`sold_quantity` AS `sold_quantity`,
    `sales_post_inv_disc`.`total_gross_price` AS `total_gross_price`,
    `sales_post_inv_disc`.`pre_invoice_disc` AS `pre_invoice_disc`,
    `sales_post_inv_disc`.`net_invoice_sales` AS `net_invoice_sales`,
    `sales_post_inv_disc`.`post_inv_discount_pct` AS `post_inv_discount_pct`,
    round(
        (
            `sales_post_inv_disc`.`net_invoice_sales` - (
                `sales_post_inv_disc`.`net_invoice_sales` * `sales_post_inv_disc`.`post_inv_discount_pct`
            )
        ),
        2
    ) AS `nett_sales`
FROM `sales_post_inv_disc`
*/

select * from net_sales