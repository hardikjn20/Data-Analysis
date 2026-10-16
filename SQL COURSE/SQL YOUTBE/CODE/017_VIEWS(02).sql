-- Provide view that combines data from orders , products , cusotmers and employees

CREATE VIEW V_Order_Details as (
SELECT
	o.orderid,
    o.orderdate,
    p.product,
    p.category,
    concat_ws(' ',c.firstname , c.lastname) as customer_name,
    c.country as customer_country,
    concat_ws(' ', e.firstname,e.lastname) as employee_name,
    e.department as employee_department,
    o.sales,
    o.quantity
FROM orders as o
LEFT JOIN products as p
on p.productid = o.productid
LEFT JOIN customers as c
on c.customerid = o.customerid
LEFT JOIN employees as e
on e.employeeid = o.salespersonid
)