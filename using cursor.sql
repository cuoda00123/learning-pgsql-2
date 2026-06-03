declare cur_all_movies refcursor;

declare 
cur_all_movies cursor
for
select movie_name , movie_length from movies;

declare 
cur_all_movies_by_year cursor (custom_year integer)
for 
select movie_name, movie_length
from movies
where extract('year' from release_date) = custom_year

select * from PUBLIC.DIRECTORS D 

open cur_usa_directors
for
select 
first_name,
last_name,
date_of_birt
from directors
where nationality = 'American'


declare 
cur_all_movies_by_year cursor (custom_year integer)
for 
select movie_name, movie_length
from movies
where extract('year' from release_date) = custom_year

open cur_all_movies_by_year (custom_year:=2010)

close cur_all_movies_by_year;


-- full use of cursor

select 
*
from MOVIES order by movie_name

do 
$$
declare
	output_text text default '';
	rec_movie record ;
	cur_all_movies cursor
	for
	select * from movies;
begin
	open cur_all_movies;
	loop
		fetch cur_all_movies into rec_movie;
		exit when not found;
		output_text := output_text || ',' || rec_movie.movie_name;
	end loop;
raise notice 'all movies names %', output_text;
end;
$$

create or replace function get_movie_names_by_year(custom_year integer)
returns text
language plpgsql
as
$$
declare
	movie_names text default '';
rec_movie record;
cur_all_movies_by_year cursor (custom_year integer)
for
 select movie_name, extract('year' from release_date) as release_year
from movies
where extract ('year' from release_date) = custom_year;
begin
	open cur_all_movies_by_year(custom_year);
	loop
		fetch cur_all_movies_by_year into rec_movie;
		exit when not found;

		if rec_movie.movie_name like '%star%' then 
			movie_names := movie_names || ',' || rec_movie.movie_name || ':' || rec_movie.release_year;
		end if;
	end loop;
	close cur_all_movies_by_year;
	return movie_names;
end
$$

select  get_movie_names_by_year(1980)


















