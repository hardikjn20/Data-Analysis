# Q1 gettig top 5 markets by net_sales

SELECT 
		market,
		ROUND( SUM(nett_sales)/1000000,2) as net_sales_mln
FROM net_sales
where fiscalyr = 2020
Group by market 
order by net_sales_mln desc
limit 5;


# Q2 Getting top 5 customers by net_sales

SELECT 
		c.customer,
		ROUND( SUM(nett_sales)/1000000,2) as net_sales_mln
FROM net_sales as n
join dim_customer as c
	on c.customer_code = n.customer_code
where fiscalyr = 2021
Group by c.customer
order by net_sales_mln desc
limit 5;


# Q3 top prodcuts by net_sales

SELECT 
		product,
		ROUND( SUM(nett_sales)/1000000,2) as net_sales_mln
FROM net_sales 
where fiscalyr = 2021
Group by product
order by net_sales_mln desc
limit 5;