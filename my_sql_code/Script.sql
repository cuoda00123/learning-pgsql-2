select * from actors a where a.first_name like 'A%' 

select  * from actors where date_of_birth is null or first_name is null

select * from movies_revenues mr where mr.revenues_domestic is null or mr.revenues_international is null

select concat (first_name, ' ', last_name) as actors_name from actors a 

select concat (first_name, ' , ', last_name , ' , ' , date_of_birth) from actors a 

show timezone

select timeofday()

create extension if not exists "uuid-ossp"

select uuid_generate_v1()

select uuid_generate_v4()

