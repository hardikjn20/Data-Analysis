# SUBQUERY return a sinlge value and also a list of value

#Q select a movie with highest imdb_rating
select * from movies
where imdb_rating in ((select max(imdb_rating) from movies),
					  (select min(imdb_rating) from movies));

# --------------------------------------------------------------------------
# SUBQUERY return a  table 

#Q select all the acotrs whose age > 70 and < 85
select 
	year(curdate()) - birth_year as age ,  # 1st method by having
    name 
from actors
having age between 70 and 85;


select * from
(select 
	year(curdate())-birth_year as age ,  # 2nd method by subquery
    name 
from actors) t
where age > 70 and age < 85;


