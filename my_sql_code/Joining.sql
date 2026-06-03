select
	*
from
	movies
order by
	director_id;

select
	*
from
	directors d;

select
	m.movie_name ,
	m.director_id,
	d.first_name
from
	movies m
inner join directors d on
	m.movie_id = d.director_id
where
	m.movie_lang = 'English'
	and m.director_id = 3
order by
	m.director_id asc;

select
	*
from
	movies m
inner join directors
		using (director_id);

select
	m.director_id ,
	d.director_id
from
	movies m
inner join directors d
		using (director_id);

select
	*
from
	movies m
join movies_revenues mr on
	m.movie_id = mr.movie_id;

select
	*
from
	movies
join directors d
		using (director_id)
join movies_revenues mr
		using(movie_id);

select
	m.movie_name ,
	d.first_name || ' ' || d.last_name as "Director name" ,
	mr.revenues_domestic
from
	movies m
inner join directors d on
	m.movie_id = d.director_id
inner join movies_revenues mr on
	m.movie_id = mr.movie_id;

select
	m.movie_name ,
	d.first_name || ' ' || d.last_name as "Director name"
from
	movies m
inner join directors d
		using (director_id)
inner join movies_revenues mr
		using (movie_id)
where
	m.movie_lang in ('English', 'Chinese', 'Japanese')
	and mr.revenues_domestic > 100;

select
	m.movie_name ,
	concat(d.first_name , ' ', d.last_name ),
	m.movie_lang ,
	mr.revenues_domestic,
	mr.revenues_international,
	(mr.revenues_domestic + mr.revenues_international) as "Total revenues"
from
	movies m
inner join directors d on
	m.director_id = d.director_id
inner join movies_revenues mr on
	m.movie_id = mr.movie_id
order by
	"Total revenues" desc nulls last
limit 5;

select
	m.movie_name ,
	concat(d.first_name , ' ', d.last_name ) as "Director_name",
	m.movie_lang ,
	mr.revenues_domestic ,
	mr.revenues_international,
	(mr.revenues_domestic + mr.revenues_international) as "Total revenues"
from
	movies m
inner join directors d on
	m.director_id = d.director_id
inner join movies_revenues mr on
	m.movie_id = mr.movie_id
where
	m.release_date between '2005-01-01' and '2008-12-31'
order by
	6 desc nulls last
limit 10;
-- Left join;
select
	concat(d.first_name , ' ', d.last_name ) as "Director_name",
	m.movie_name
from
	directors d
left join movies m on
	m.director_id = d.director_id;

select
	concat(d.first_name , ' ', d.last_name ) as "Director_name",
	m.movie_name,
	m.movie_lang
from
	directors d
left join movies m on
	m.director_id = d.director_id
where
	m.movie_lang in ('English', 'Chinese');

select
	concat(d.first_name , ' ', d.last_name ) as "Director_name",
	count(*)
from
	directors d
left join movies m on
	d.director_id = m.director_id
group by
	d.first_name ,
	d.last_name
order by
	2 desc;

select
	concat(d.first_name , ' ', d.last_name ) as "Director_name",
	m.movie_name ,
	m.age_certificate
from
	directors d
left join movies m on
	m.director_id = d.director_id
where
	d.nationality in ('American', 'Chinese', 'Japanes');

select
	concat(d.first_name , ' ', d.last_name ) as "Director_name",
	SUM(mr.revenues_domestic + mr.revenues_international ) as "Total_revenues"
from
	directors d
left join movies m on
	d.director_id = m.director_id
left join movies_revenues mr on
	m.movie_id = mr.movie_id
group by
	d.first_name ,
	d.last_name
order by
	2 desc nulls last;
--Right joins
select
	d.first_name ,
	d.last_name ,
	m.movie_name
from
	directors d
right join movies m on
	d.director_id = m.director_id;

select
	m.movie_name ,
	d.first_name ,
	d.last_name ,
	m.movie_lang
from
	movies m
right join directors d on
	d.director_id = m.director_id
where
	m.movie_lang in ('English', 'Chinese');

select
	d.first_name ,
	d.last_name ,
	count(*)
from
	directors d
right join movies m on
	d.director_id = m.director_id
group by
	d.first_name,
	d.last_name
order by
	3 desc,
	d.first_name;
--full joins;
-- join multiple table
select
	*
from
	actors a
join movies_actors ma on
	ma.actor_id = a.actor_id
join movies m on
	m.movie_id = ma.movie_id
join directors d on
	d.director_id = m.director_id
join movies_revenues mr on
	m.movie_id = mr.movie_id;
-- self join;
select
	m.movie_name ,
	m2.movie_name ,
	m.movie_length
from
	movies m
inner join movies m2 on
	m.movie_length = m2.movie_length
	and m.movie_name <> m2.movie_name;

select
	t1.movie_name,
	t2.director_id
from
	movies t1
join movies t2 on
	t1.director_id = t2.movie_id
	
	
-- cross join
select * from actors a 

select * from directors d
	

select * from actors cross join actors a 
	
-- natural join

select * from movies natural join directors d 


-- colesce
select coalesce (100,2 )	
	
	
	
	
	
	
	
	
	
	
	
	
