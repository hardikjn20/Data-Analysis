Use moviesdb;
select * from movies;
select title , industry from movies;
select * from movies where industry = "bollywood";
select * from movies where industry = "bollywood" and language_id = 1;
select * from movies where industry = "bollywood" or language_id = 1;
select distinct studio from movies;
/*
WILD CARD SEARCH
	select * from movies Where title Like "%thor%";
*/
select * from movies where studio ="";

-- EXERCISE 1 -- 

-- Print all movie titles and release year for all Marvel Studios movies.
select title,release_year from movies where studio ="Marvel Studios";

-- Print all movies that have Avenger in their name.
select title from movies where title like "%Avenger%";

-- Print the year when the movie "The Godfather" was released.
select release_year from movies where title = "The Godfather";

-- Print all distinct movie studios in the Bollywood industry.
select distinct studio from movies where industry = "bollywood";
