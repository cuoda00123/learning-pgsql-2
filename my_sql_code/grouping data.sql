select movie_lang, count(movie_lang) from movies group by movie_lang 

select movie_lang , AVG(movie_length) from movies group by movie_lang 

select age_certificate , SUM(movie_length) from movies group by age_certificate 

select movie_lang , MIN(movie_length ) , MAX(movie_length ) from movies group by movie_lang order by MAX(movie_length ) desc 

select movie_length from movies group by  movie_length 

select movie_lang, age_certificate , AVG(movie_length) from movies group by movie_lang , age_certificate 

select movie_lang, age_certificate , AVG(movie_length) from movies where movie_length > 100 group by movie_lang , age_certificate 

select age_certificate , avg(movie_length) from movies where age_certificate = '15' group by age_certificate 

select nationality , count(*) from directors d group by d.nationality 

select  movie_lang ,age_certificate, SUM(movie_length) from movies group by age_certificate , movie_lang 

select movie_lang, sum(movie_length)  from movies group by movie_lang having SUM(movie_length ) > 200 order by sum(movie_length )

select director_id , sum(movie_length)  from  movies group by director_id having sum(movie_length) > 200 order by 2 desc 

