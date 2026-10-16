# Q generate all hindi movies sorted by theri revenue amount in millioons 

Select m.title , f.unit , f.currency ,
	CASE
		WHEN unit = "Thousands" then round(revenue/1000,2)
        When unit = "Billions" then round(revenue*1000,2)
        ELSE revenue
	END as revenue_mln
From movies as m
Join financials as f
	on m.movie_id = f.movie_id
Join languages as l 
	on l.language_id = m.language_id
Where l.name = "Hindi"
order by revenue_mln DESC