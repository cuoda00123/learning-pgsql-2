select
	d.first_name ,
	d.last_name,
	'directors' as "tablename"
from
	directors d
union
select
	a.first_name ,
	a.last_name,
	'actors' as "tablename"
from
	actors a
order by
	first_name asc;

select
	d.first_name ,
	d.last_name ,
	'directors' as "tablename"
from
	directors d
where
	d.nationality in ('American', 'Japenese', 'Chinese')
union 
select
	a.first_name ,
	a.last_name ,
	'actor' as "tablename"
from
	actors a
where
	a.gender = 'F';

select
	d.first_name ,
	d.last_name ,
	'directors' as "tablename"
from
	directors d
union
select
	a.first_name ,
	a.last_name,
	'actors' as "tablename"
from
	actors a
where
	a.date_of_birth > '1990-12-31';
-- intersect
select
	d.first_name ,
	d.last_name
from
	directors d
intersect
select
	a.first_name ,
	a.last_name
from
	actors a
	

-- expect

select d.first_name, d.last_name from directors d
except 
select a.first_name , a.last_name  from actors a 
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	