# Q show all moives with their language names
select 
	  m.title , l.name , l.language_id 
from movies as m
INNER JOIN languages as l
on m.language_id = l.language_id ;

# q2 show all telgu movies name 
select title from movies m
LEFT JOIN languages l
on m.language_id = l.language_id
Where l.name = "Telugu";

# q3 sho language and no of movies release in that laguage
select 
	l.name ,
    count(m.movie_id) as no_movies
from languages as l
left join movies m
using (language_id)   
group by language_id
order by no_movies desc
