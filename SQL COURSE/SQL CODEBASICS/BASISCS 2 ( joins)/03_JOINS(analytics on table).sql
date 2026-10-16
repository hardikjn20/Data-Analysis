Select 
	m.movie_id , m.title , f.budget , f.revenue , f.currency , 
    CASE 
		When unit = "thousands" then round((revenue - budget)/1000,2)
        When unit = "Billions" then round((revenue - budget)*1000,2)
        Else round((revenue-budget),2)
	END as Profit_mln
From movies m
Join financials f
on m.movie_id = f.movie_id 
Where industry = "bollywood"
order by Profit_mln Desc ;