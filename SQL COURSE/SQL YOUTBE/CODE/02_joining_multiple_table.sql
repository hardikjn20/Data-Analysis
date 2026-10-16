use salesdb;

/*
 Retrive a list of all orders, along with the related customer ,product and emplyee detils for each display :
Order ID , cusotmer name , product name , sales , price, sales's person's name 
*/

select 
	o.orderID , o.Sales,
    c.FirstName as Customer_Fname, c.LastName as Customer_Lname,
    p.product as product_name , p.Price,
    e.firstname as Employee_Fname , e.lastname as Employee_Lname
From orders as o 
LEFT JOIN customers as c
	on o.CustomerID = c.CustomerID
LEFT JOIN products as p
	on o.ProductID = p.ProductID
LEFT JOIN employees as e
	on e.employeeID = o.salespersonID ;



