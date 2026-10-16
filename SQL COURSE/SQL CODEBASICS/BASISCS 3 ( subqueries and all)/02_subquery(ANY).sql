# Q1 Select actors who acted in any of these movies (101 , 110 , 121)

-- 1) using ANY 
Select 
	*
FROM actors 
Where actor_id = ANY( 
						SELECT
							actor_id
						FROM movie_actor 
                        Where movie_id in(101,110,121)
					 ) ;
                     
-- 2) using JOIN ( common method)
SELECT 
	a.actor_id,
	a.name
from actors as a
INNER JOIN movie_actor as m
on a.actor_id = m.actor_id
WHERE m.movie_id IN (101,110,121) ;

-- 3) using IN
Select 
	actor_id,
    name
from actors
where actor_id IN (
					SELECT 
						actor_id 
					FROM movie_actor 
					WHERE movie_id IN (101, 110, 121)
				  ) ;
                  
-- 4) using EXISTS
Select
	actor_id,
    name
FROM actors as a
Where EXISTS (
				SELECT 1
                From movie_actor as ma 
                where a.actor_id = ma.actor_id
					AND movie_id IN (101,110,121)
			  );


# Q2 select all movies whose rating in greater than any of the marvel movie rating 

Select 
	title,
    imdb_rating
from movies 
where imdb_rating > ANY (
							Select 
								imdb_rating
							From movies
							Where studio = "Marvel Studios" );