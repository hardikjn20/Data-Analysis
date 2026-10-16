# INNER JOIN 
Select 
	m.movie_id , m.title ,f.budget , f.revenue , f.currency , f.unit 
From movies as m 
inner join financials as f
On m.movie_id = f.movie_id;


# LEFT JOIN
select 
	m.movie_id , m.title , f.budget , f.revenue , f.currency , f.unit
FROM movies as m
LEFT JOIN financials as f
ON m.movie_id = f.movie_id;


# RIGHT JOIN
select 
	f.movie_id , m.title , f.budget , f.revenue , f.currency , f.unit
FROM movies as m
RIGHT JOIN financials as f
ON m.movie_id = f.movie_id;


# full join
select 
	m.movie_id , m.title , f.budget , f.revenue , f.currency , f.unit
FROM movies as m
LEFT JOIN financials as f
ON m.movie_id = f.movie_id

UNION

select 
	f.movie_id , m.title , f.budget , f.revenue , f.currency , f.unit
FROM movies as m
RIGHT JOIN financials as f
ON m.movie_id = f.movie_id;