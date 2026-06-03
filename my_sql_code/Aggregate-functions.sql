select count(*) from movies

select count (distinct(movie_lang)) from movies

select count(distinct(director_id)) from movies

select count(*) from movies where movie_lang = 'Japanese'

select revenues_domestic from movies_revenues mr 

select sum(revenues_domestic) from movies_revenues mr where mr.revenues_domestic >200

select sum(movie_length) from movies where movie_lang  = 'English'

select sum(distinct(revenues_domestic)) from movies_revenues mr 

select max(movie_length) from movies

select min(movie_length) from movies

select max(movie_length) from movies where movie_lang  = 'English'

select min(release_date) from movies where movie_lang ='Chinese'

select max(movie_name) from movies

select greatest(200,5,9)

select least(10,-10, 4)

select greatest('a', 'b', 'c')

select greatest(mr.revenues_domestic , mr.revenues_international ) as "greatest" from movies_revenues mr 

select avg(movie_length) from movies

select avg(distinct movie_length) from movies where movie_lang  = 'Chinese'

select 2+10;
select 2-10;
select 20/10;
select 2*10;
select 2%10






















