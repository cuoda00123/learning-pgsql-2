create schema sales

create schema hr

alter schema sales rename to programming

drop schema hr

drop schema programming

select * from hr.public.employees e 

show search_path

set search_path to '$user', hr, public

select * from test

alter schema hr owner to navneet

