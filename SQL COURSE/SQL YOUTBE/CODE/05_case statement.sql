USE salesdb;

/*
 create a report showing total sales for each of the following categories:
 High(sales over 50) , Medium ( sales 21-50) and low (sales 20 or less)
 Sort the categories from high to low
 */
 
 SELECT 
    category, SUM(sales) AS total_sales
FROM
    (SELECT 
        OrderId,
            Sales,
            CASE
                WHEN sales > 50 THEN 'HIGH'
                WHEN sales > 20 THEN 'MEDIUM'
                ELSE 'LOW'
            END AS category
    FROM
        Orders) AS t
GROUP BY category
ORDER BY total_sales DESC;

-- Retrive employee details with gender displaed as full text 

SELECT 
	employeeID,
    firstname,
    lastname,
    gender,
    CASE 
		when gender = 'F' then 'Female'
		when gender = 'M' then 'Male'
        ELSE 'Not Avaiable'
	END as GenderFullText
from employees;