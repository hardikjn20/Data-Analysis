use mydatabase;

select * from customers;

select score from customers order by score DESC;

select score from customers 
where country = "Germany"
order by score DESC;

select * from customers 
order by country ASC , score desc;

--   GROUP BY
select country, avg(score) from customers group by country; 

-- not useful bad practice {AVOID USE OF *}
select *,  sum(score) from customers group by country; 

