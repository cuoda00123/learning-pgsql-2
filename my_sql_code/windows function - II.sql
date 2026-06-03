select e.first_name , e.last_name , e.salary ,d.department_name,
row_number() over (order by salary)
from employees e 
inner join departments d on e.department_id  = d.department_id

select e.first_name , e.last_name , e.salary ,d.department_name,
row_number() over (partition by d.department_name order by salary)
from employees e 
inner join departments d on e.department_id = d.department_id

select * from (select e.first_name , e.last_name , e.salary, d.department_name ,
row_number() over (partition by d.department_name order by salary desc) from employees e 
inner join departments d on e.department_id = d.department_id ) as t
where t."row_number" = 2

select distinct salary, row_number() over(order by salary) from employees e order by 1 desc

select salary , row_number() over (order by salary desc) from (select distinct salary from employees e ) as t 

select * from 
(select e.first_name , e.last_name , e.salary , d.department_name,
row_number() over(partition by d.department_name order by e.salary )
from employees e 
inner join departments d on d.department_id = e.department_id ) as t
where t."row_number" between 6 and 10

select * from 
(select salary , row_number() over (order by e.salary desc) from employees e ) as t
where t."row_number" between 6 and 10

select e.first_name , e.salary ,SUM(e.salary ) over() as total_salary, 
round(salary/SUM(e.salary ) over() * 100,2) as salary_percentage
from employees e 
order by 4 desc

select e.first_name , e.salary ,avg(e.salary ) over() as total_salary
from employees e 

select e.first_name , e.salary , e.salary - lag(e.salary , 1 ) over (order by e.salary desc) as diff_next
from employees e order by salary desc

select first_name, salary ,salary - last_value(salary) over w 
from employees e 
window w as (order by salary desc rows between unbounded preceding and unbounded following)

select MIN(salary) from employees e 

select first_name,  salary , rank() over w , dense_rank() over w from employees e 
window w as (order by salary desc)

select e.first_name , salary, e.department_id,
rank() over w_department,
rank() over w_all_department
from employees e 
window 
w_department as (partition by department_id order by salary desc),
w_all_department as (order by salary desc)
order by 3, 2 desc 

















