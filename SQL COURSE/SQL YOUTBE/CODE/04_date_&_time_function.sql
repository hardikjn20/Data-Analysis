# PART EXTRACTIO
USE salesdb;

select  creationtime,
YEAR(creationtime) as year,
MONTH(creationtime) as month,
day(creationtime) as day
from orders;

select creationtime,
datepart(year,creationtime) as year  -- datepart work ofr SQL SERVER 
from orders;