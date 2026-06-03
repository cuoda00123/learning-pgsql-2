select
	AVG(movie_length)
from
	movies m;

select
	movie_name,
	movie_length
from
	movies m
where
	movie_length > (
	select
		AVG(movie_length)
	from
		movies m )
order by
	2 desc;

select
	movie_name,
	movie_length
from
	movies m
where
	movie_length > (
	select
		AVG(movie_length)
	from
		movies m
	where
		m.movie_lang = 'English' )
order by
	2 desc;

select
	first_name,
	last_name ,
	a.date_of_birth
from
	actors a
where
	a.date_of_birth > (
	select
		a2.date_of_birth
	from
		actors a2
	where
		a2.first_name = 'Douglas');

select
	movie_id,
	movie_name,
	movie_lang
from
	movies m
where
	m.movie_id in(
select mr.movie_id from movies_revenues mr where mr.revenues_domestic >200);

select
	movie_id ,
	movie_name,
	movie_lang
from
	movies
where
	movie_id in (
	select
		movie_id
	from
		movies_revenues mr
	where
		mr.revenues_domestic > mr.revenues_international );

select
	d.director_id ,
	d.first_name,
	d.last_name ,
	sum(mr.revenues_domestic + mr.revenues_international ) as "Total_revenues"
from
	directors d
inner join movies m on
	m.director_id = d.director_id
inner join movies_revenues mr on
	m.movie_id = mr.movie_id
where
	(mr.revenues_domestic + mr.revenues_international ) >
(
	select
		AVG(mr.revenues_domestic + mr.revenues_international )
	from
		movies_revenues mr
	inner join movies m on
		m.movie_id = mr.movie_id
	where
		m.movie_lang = 'English')
group by
	d.director_id
order by
	"Total_revenues" desc ,
	1 asc;
-- from me subqueries ka hmesha alises hota h




































