-- Find the total sales across all orders, additionally provide details such orderId and orderDate
SELECT
	orderID,
    orderDate,
    Sum(sales) OVER() as total_sales
from orders;

-- Find the total sales for each product , additionally provide details such orderId and orderDate
SELECT
	orderID,
    orderDate,
    productid,
    Sales,
    Sum(sales) OVER() as total_sales,
    Sum(sales) OVER(PARTITION BY productid) as total_sales_byProducts
from orders;

-- FInd the total sales for each combination of product and order status
SELECT
	orderID,
    orderDate,
    productid,
    Sales,
    orderstatus,
    Sum(sales) OVER() as total_sales,
    Sum(sales) OVER(PARTITION BY productid) as total_sales_byProducts,
    sum(sales) over(PARTITION BY productid,orderstatus) as sales_by_product_and_status
from orders;