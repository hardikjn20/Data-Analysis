USE food_db;

-- CROSS JOIN
Select * ,
		concat_ws('-',name ,variant_name) as full_name,
        round(price + variant_price ,1) as total_price
From items 
cross join variants ;

