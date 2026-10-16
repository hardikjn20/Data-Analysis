USE moviesdb;

# AND using as range filter 
select * from movies where imdb_rating >= 6 and imdb_rating <= 8;
# BETWEEN  
select * from movies where imdb_rating  between 6 and 8;
# OR 
select * from movies where release_year=2019 or release_year = 2022 or release_year = 2018 ;
# SAME THING USING {IN}
select * from movies where release_year IN (2019,2022,2018); 
# numeric NULL value 
select * from movies where imdb_rating is NULL;

select * from movies where imdb_rating is NOT  NULL; 
# ORDER BY
select * from movies where industry = "bollywood" order by imdb_rating ASC ;
# LIMIT
select * from movies where industry = "bollywood" order by imdb_rating DESC limit 5 ;
# OFFSET --> it is like an index start from 0 
select * from movies where industry = "hollywood" order by imdb_rating DESC limit 5 offset 1 ;


# EXERCISE 

# Q1 Print all movies in the order of their release year (latest first)
select title,release_year from movies order by release_year DESC;

# Q2  All movies released in the year 2022
select title, release_year from movies where release_year = 2022;

# Q3  Now all the movies released after 2020
select title , release_year from movies where release_year > 2020;

# Q4  All movies after the year 2020 that have more than 8 rating
select title , release_year,imdb_rating from movies where release_year > 2020 and imdb_rating > 8;

# Q5  Select all movies that are by Marvel studios and Hombale Films
select title from movies where studio in ("marvel studios","hombale films");

# Q6 Select all THOR movies by their release year
select title , release_year from movies where title like "%thor%" order by release_year Asc;

# Q7 Select all movies that are not from Marvel Studios
select * from movies where studio != "Marvel studios";