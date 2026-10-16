# Need title , acotrs 
select
	m.movie_id , 
    m.title as title , 
    GROUP_CONCAT(a.name SEPARATOR ', ') AS actors
from movies as m
JOIN movie_actor as ma 
	on m.movie_id = ma.movie_id 
JOIN actors as a 	
	on a.actor_id = ma.actor_id 
group by m.movie_id ;

# need actors and their all movies
select 
	a.name as actor_name,
    group_concat(m.title separator " | ") as movies,
    COUNT(m.title) as no_movies
from actors as a
Join movie_actor as ma 
	on ma.actor_id = a.actor_id
Join movies as m
	on ma.movie_id = m.movie_id
group by a.actor_id
order by no_movies DESC;