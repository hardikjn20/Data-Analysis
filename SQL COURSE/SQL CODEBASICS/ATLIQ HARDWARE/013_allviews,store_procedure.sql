/*
DROP PROCEDURE get_monthly_gross_sales_for_customers;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_monthly_gross_sales_for_customers`(in_customer_code TEXT)
BEGIN
	SELECT
		s.date,
		ROUND(SUM((gp.gross_price * s.sold_quantity)),2) as total_gross_price_product
	FROM fact_sales_monthly as s
	JOIN fact_gross_price as gp
		ON gp.product_code = s.product_code 
		AND gp.fiscal_year = get_fiscal_year(s.date)
	WHERE
		find_in_set(s.customer_code,in_customer_code) > 0
	GROUP BY 1 ;
END
*/

/*
DROP VIEW sales_post_inv_disc;
CREATE ALGORITHM = UNDEFINED DEFINER = `root` @`localhost` SQL SECURITY DEFINER VIEW `sales_post_inv_disc` AS
SELECT
    `s`.`date` AS `date`,
    `s`.`fiscalyear` AS `fiscalyear`,
    `s`.`customer_code` AS `customer_code`,
    `s`.`market` AS `market`,
    `s`.`product_code` AS `product_code`,
    `s`.`product` AS `product`,
    `s`.`variant` AS `variant`,
    `s`.`sold_quantity` AS `sold_quantity`,
    `s`.`total_gross_price` AS `total_gross_price`,
    `s`.`pre_invoice_disc` AS `pre_invoice_disc`,
    round(
        (
            `s`.`total_gross_price` - (
                `s`.`total_gross_price` * `s`.`pre_invoice_disc`
            )
        ),
        2
    ) AS `net_invoice_sales`,
    (
        `pos`.`discounts_pct` + `pos`.`other_deductions_pct`
    ) AS `post_inv_discount_pct`
FROM (
        `sales_pre_inv_disc` `s`
        JOIN `fact_post_invoice_deductions` `pos` ON (
            (
                (`pos`.`date` = `s`.`date`)
                AND (
                    `pos`.`customer_code` = `s`.`customer_code`
                )
                AND (
                    `pos`.`product_code` = `s`.`product_code`
                )
            )
        )
    )
*/

/*
DROP VIEW sales_pre_inv_disc;
CREATE ALGORITHM = UNDEFINED DEFINER = `root` @`localhost` SQL SECURITY DEFINER VIEW `sales_pre_inv_disc` AS
SELECT
    `s`.`date` AS `date`,
    `s`.`fiscal_year` AS `fiscalyear`,
    `s`.`customer_code` AS `customer_code`,
    `s`.`product_code` AS `product_code`,
    `p`.`product` AS `product`,
    `p`.`variant` AS `variant`,
    `s`.`sold_quantity` AS `sold_quantity`,
    `c`.`market` AS `market`,
    `pre`.`pre_invoice_discount_pct` AS `pre_invoice_disc`,
    round(
        (
            `gp`.`gross_price` * `s`.`sold_quantity`
        ),
        2
    ) AS `total_gross_price`
FROM (
        (
            (
                (
                    `fact_sales_monthly` `s`
                    JOIN `dim_product` `p` ON (
                        (
                            `p`.`product_code` = `s`.`product_code`
                        )
                    )
                )
                JOIN `fact_gross_price` `gp` ON (
                    (
                        (
                            `gp`.`product_code` = `s`.`product_code`
                        )
                        AND (
                            `gp`.`fiscal_year` = `s`.`fiscal_year`
                        )
                    )
                )
            )
            JOIN `fact_pre_invoice_deductions` `pre` ON (
                (
                    (
                        `pre`.`customer_code` = `s`.`customer_code`
                    )
                    AND (
                        `pre`.`fiscal_year` = `s`.`fiscal_year`
                    )
                )
            )
        )
        JOIN `dim_customer` `c` ON (
            (
                `s`.`customer_code` = `c`.`customer_code`
            )
        )
    )

*/