create or replace
view v_movie_quick as
select
	movie_name,
	movie_length,
	m.release_date
from
	movies m;

create or replace
view v_movie_with_directors as
select
	first_name,
	last_name,
	m.movie_name
from
	directors d
join movies m on
	d.director_id = m.director_id;

select
	*
from
	v_movie_quick;

alter view v_movie_quick rename to v_movie_quick2;

drop view v_movie_quick2;

create or replace
view v_movies_after_1997 as
select
	*
from
	movies m
where
	m.release_date > '1997-12-31'
order by
	m.release_date;

create or replace
view v_english_movie as
select
	*
from
	movies m
where
	m.movie_lang = 'English';

create or replace
view v_actors_directors as
select
	first_name ,
	last_name ,
	'actors' as people_type
from
	actors a
union
select
	first_name ,
	last_name ,
	'directors' as people_type
from
	directors d;

select
	*
from
	companies c;

select
	current_database();

create or replace
view v_directors as
select
	first_name,
	last_name
from
	directors;

select
	*
from
	v_directors;

select
	*
from
	v_directors vd;

create or replace
view vu_directors as
select
	first_name ,
	last_name
from
	directors;

create table countries(
country_id serial primary key,
country_code varchar(4),
city_name varchar(100)
);

insert
	into
	countries(country_code, city_name)
values 
('us',
'new york'), 
('In',
'mumbai'), 
('In',
'patna');

select
	*
from
	countries;

create or replace
view v_cities_In as
select
	*
from
	countries
where
	country_code = 'In' with check option;

select
	*
from
	v_cities_In;

insert
	into
	v_cities_In (country_code,
	city_name)
values ('In',
'Delhi');

create materialized view if not exists mv_directors as
select
	first_name,
	last_name
from
	directors;

select
	*
from
	mv_directors md;

refresh materialized view mv_directors;

create materialized view mv_directors_us as
select
	director_id ,
	first_name,
	last_name ,
	date_of_birth,
	nationality
from
	directors d
where
	d.nationality = 'American'
with no data;

refresh materialized view mv_directors_us;

select
	*
from
	mv_directors_us mdu;

drop materialized view mv_directors_us;

create unique index idx_u_mv_directors_us_director_id on
mv_directors_us (director_id);

refresh materialized view concurrently mv_directors_us;

create table page_clicks(
rec_id serial primary key,
page varchar(200),
click_time timestamp ,
user_id bigint
);

select
	*
from
	page_clicks;

insert
	into
	page_clicks (page,
	click_time,
	user_id)
select
	(
case
		(random()* 2)::int
	when 0 then 'klicanalytics.com'
		when 1 then 'clickapis.com'
		when 2 then 'google.com'
	end
) as page,
	now() as click_time,
	(floor(random() * (111111111-1000000 + 1)+ 1000000))::int as user_id
from
	GENERATE_SERIES(1, 10000) seq;

create materialized view mv_page_clicks as
select
	date_trunc('day', click_time) as day,
	page,
	count(*) as total_clicks
from
	page_clicks
group by
	day ,
	page

select * from mv_page_clicks

select oid::regclass::text from pg_class where relkind= 'm' order by 1

	
	






















