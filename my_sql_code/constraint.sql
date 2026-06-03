create table table_nn(
id serial primary key,
tag text not null 
)

insert into table_nn (tag) values ('Navneet')

select * from table_nn


select current_database()

create table t_grade(
course_id varchar(100) not null ,
student_id varchar(100) not null,
grade int not null ,
primary key (course_id, student_id)
)

select * from t_grade

insert into t_grade(course_id, student_id , grade)
values('math', 's1', 90),
('physics', 's1', 90),
('chemistry', 's1', 89),
('computer science', 's1', 94),
('math', 's2', 90),
('physics', 's2', 90),
('chemistry', 's2', 89),
('computer science', 's2', 94)

drop table t_grade


create table t_products(
product_id int primary key,
product_name varchar(100) not null,
product_price varchar(100) not null ,
supplier_id int references t_supplier(supplier_id)
)

create table t_supplier(
supplier_id serial primary key,
supplier_name varchar(100)
)


create table staff(
staff_id serial primary key ,
first_name varchar(50),
last_name varchar(50),
birth_date date check (birth_date > '2006-01-01')
)











