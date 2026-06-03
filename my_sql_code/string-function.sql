select split_part('1,2,3', ',' , 2)

select split_part('1|@|\', '|', 3)

select movie_name, release_date, split_part(release_date::text, '-', 1) as release_year from movies

-- trim

select TRIM(leading from '   amazing pgsql'), trim(trailing from 'amazing postgresql   '), trim ('   amazing psql   ')

select TRIM(leading '0' from cast(000123 as text))

select ltrim('yummy', 'y');
select RTRIM('yummy', 'y');
select btrim('yummy', 'y')

-- pad

select lpad('database', 15 , '*');
select rpad('database', 15 , '*')

--length
select length('amazing postgresql')

select length(cast(123456789 as text))

select 
first_name || ' ' || last_name as full_name, 
length(first_name || ' ' || last_name) as full_name_length 
from directors d 
order by 2 desc


-- position

select position('azing' in 'Amazing postgresql')

--strpos
select strpos('dreams comes true', 'true')

select first_name, last_name from directors d where strpos(d.last_name , 'on') > 0

-- substring

select substring('what a wonderful life' from 1 for 8)

select substring('what a wonderful world' for 10)


-- repeat

select repeat('a', 10)

-- replace

select replace('what a amazing world', 'a', 'an')









































