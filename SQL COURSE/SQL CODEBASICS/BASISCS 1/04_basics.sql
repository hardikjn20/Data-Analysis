--    HAVING CLAUSE 

# print all years where more than 2 movies were released
select release_year , 
	count(*)as cnt 	
from movies group by release_year having cnt > 2; 

--   CURDATE
select year(curdate());

-- get age of actors from acotrs table
select * , year(curdate()) - birth_year as age from actors;
