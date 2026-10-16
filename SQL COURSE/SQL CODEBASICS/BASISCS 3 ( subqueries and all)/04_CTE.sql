# movies that produced 500 % profit their rating was less than avg rating for all movies

-- using SUBquery 
SELECT 
	m.movie_id,
    m.title,
    m.imdb_rating,
    round((f.revenue-f.budget)*100 / f.budget , 2) as pct_profit
From movies m
JOIN financials f
on f.movie_id = m.movie_id
Where 
	( 
		(f.revenue-f.budget)*100 / f.budget) >= 500
	And 
		m.imdb_rating < (SELECT  AVG(imdb_rating) from movies);


-- using CTE

with AvgRating as 
(
	Select 
		Avg(imdb_rating) as avg_rate
    From movies
),
ProfitCalc AS 
( 
	SELECT 
		m.movie_id,
        m.title,
		m.imdb_rating,
		round((f.revenue-f.budget)*100 / f.budget , 2) as pct_profit
	From movies m
    join financials f
    on f.movie_id = m.movie_id
    where f.budget > 0
)

SELECT 
	pc.movie_id,
    pc.title,
    pc.imdb_rating,
    pc.pct_profit
From ProfitCalc as pc
CROSS JOIN AvgRating ar
Where
	pc.pct_profit >= 500 
    And pc.imdb_rating < ar.avg_rate ;
