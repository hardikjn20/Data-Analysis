# combine the data from customers and employee into one table
Select firstname , lastname 
from customers 
union 
Select firstname , lastname
from employees ;

# UNION ALL
 Select firstname , lastname 
from customers 
UNION ALL
select firstname , lastname
from employees ;
 