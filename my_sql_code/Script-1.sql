create table persons(
person_id serial primary key,
first_name varchar(20) not null,
last_name varchar(20) not null 
)

select * from persons

alter table persons 
add column email varchar (100) unique 

alter table persons 
rename age to person_age

alter table persons 
drop column person_age

alter table persons 
add column age varchar(10)

alter table persons 
alter column age type int
using age::integer

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'persons';


