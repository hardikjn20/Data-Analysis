select max(imdb_rating) from movies where industry = "bollywood";

select 
	round(avg(imdb_rating),2) as avg_rating 
from movies where studio = "marvel studios";

select studio , count(*) as cnt from movies group by studio order by cnt desc ;

select 
  industry , count(industry) as cnt,
  round(avg(imdb_rating),2) as avg_rating 
from movies 
group by industry ;

select 
	studio,
	count(studio) as cnt,
	round(avg(imdb_rating),1) as avg_rating 
from movies
where studio !=""
group by studio 
order by avg_rating desc;

# EXERCISE
--  How many movies were released between 2015 and 2022
select count(*) from movies where release_year between 2015 and 2022;

--  Print the max and min movie release year
select  
	industry, 
	max(release_year) as max_year , 
    min(release_year) as min_year 
from movies group by industry ;

--  Print each year along with the number of movies released in that year, starting from the most recent year
select 
	release_year , 
    count(*) as movie_count 
from movies group by release_year order by release_year DESC;