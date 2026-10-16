# select the actor id , actor name and the total number of movies they acted in 

-- using JOIN
SELECT 
	a.actor_id,
    a.name,
    count(a.actor_id) as movie_count
From movie_actor as ma 
JOIN actors as a
on a.actor_id = ma.actor_id
GROUP BY a.actor_id
ORDER BY movie_count DESC;

-- using correlated subquery
SELECT	
	a.actor_id,
    a.name,
		( 
			SELECT 
				count(*)
            from movie_actor as ma 
            where ma.actor_id = a.actor_id
		) as movie_count
FROM actors as a
ORDER BY movie_count DESC;
