create table courses(
course_id serial primary key,
course_name varchar(100) not null,
course_level varchar(100) not null,
sold_units int not null 
)

select * from courses

INSERT INTO courses (course_name, course_level, sold_units) VALUES
('Machine Learning with Python', 'Premium', 100),
('Data Science Bootcamp', 'Premium', 50),
('Introduction to Python', 'Basic',200),
('Understanding MongoDB', 'Premium',100),
('Algorithium Design in Python', 'Premium', 200);

select * from courses

select course_level , SUM(sold_units)as "Total sold"  from courses group by 1 

select course_level ,course_name, SUM(sold_units)as "Total sold"  from courses group by 1, 2
order by 1, 2

select course_level ,course_name, SUM(sold_units)as "Total sold"  from courses group by rollup(1, 2)
order by 1, 2

CREATE TABLE inventory(
inventory_id SERIAL PRIMARY KEY,
category VARCHAR (100) NOT NULL,
sub_category VARCHAR (100) NOT NULL,
product VARCHAR(100) NOT NULL,
quantity int
);

INSERT INTO inventory (category, sub_category, product, quantity) VALUES
('Furniture', 'Chair', 'Black', 10),
('Furniture', 'Chair', 'Brown',10),
('Furniture', 'Desk', 'Blue', 10),
('Equipment', 'Computer', 'Mac', 5),
('Equipment', 'Computer', 'PC',5),
('Equipment', 'Monitor', 'Dell', 10);

select * from inventory

select category, sub_category, SUM(quantity) as "quantity"  from inventory group by category , sub_category order by 1,2

select category, sub_category, SUM(quantity) as "quantity"  from inventory group by rollup(category , sub_category) order by 1,2

select category, sub_category, SUM(quantity) as "quantity" , 
grouping(category) as "category grouping", 
grouping(sub_category) as "sub_category grouping"
from inventory 
group by rollup(category , sub_category) order by 1,2


select coalesce(category,'') as "Category", coalesce(sub_category,'') as "Sub_Category", SUM(quantity) as "quantity" , 
case 
	when grouping(category) = 1 then 'Grand total' else ''	
end as "Subtotal/Total"
from inventory 
group by rollup(category , sub_category) order by 1,2

-- category, sub category , quantity

select 
case
	when grouping(category)=1 then 'grand total'
	when grouping(sub_category) = 1 then 'subtotal ==>'
	else
	coalesce('category', '')
end as "Category", 
coalesce('sub_category', '') as "Sub Category",
SUM(quantity) as "quantity" from inventory 
group by rollup(category, sub_category)






































