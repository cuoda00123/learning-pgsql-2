create or replace
function fn_employees_update_country() returns void as
$$
update
	employees
set
	region = 'N/A'
where
	region is null
$$
language sql;

select
	fn_employees_update_country();

update
	employees e
set
	country = null
where
	e.employee_id = 1;

select
	*
from
	employees e;

create or replace
function product_min_value() returns real as
$$
select
	min(unit_price)
from
	products
$$ language sql;

select
	product_min_value();

create or replace
function product_max_value() returns real as
$$
select
	max(unit_price)
from
	products
$$ language sql;

select
	product_max_value();

create or replace
function fn_biggest_order() returns float8 as
$$
select
	max(amount)
	from (;
select
	order_id ,
	sum(unit_price * quantity) as amount
from
	order_details
group by
	order_id)
as total_amount
$$
language sql;

select
	*
from
	fn_biggest_order();

create or replace
function fn_smallest_order() returns float8 as
$$
select
	min(amount)
	from (;
select
	order_id ,
	sum(unit_price * quantity) as amount
from
	order_details
group by
	order_id)
as total_amount
$$
language sql;

select
	*
from
	fn_smallest_order();

create or replace
function fn_api_get_total_customers() returns bigint as 
$$
select
	count (*)
from
	customers
$$
language sql;

select
	fn_api_get_total_customers();

create or replace
function fn_api_get_total_products() returns bigint as 
$$
select
	count (*)
from
	products
$$
language sql;

select
	fn_api_get_total_products();

create or replace
function fn_api_get_total_orders() returns bigint as 
$$
select
	count (*)
from
	orders
$$
language sql;

select
	fn_api_get_total_orders();

create or replace
function fn_api_total_customers_empty_fax() returns bigint as
$$
select
	count(*)
from
	customers
where
	fax is null
$$
language sql;

select
	fn_api_total_customers_empty_fax();

create or replace
function fn_api_total_customers_empty_region() returns bigint as
$$
select
	count(*)
from
	customers
where
	region is null
$$
language sql;

select
	fn_api_total_customers_empty_region();

create or replace
function fn_mid(p_string varchar, p_starting_point int) returns varchar as 
$$
select
	substring(p_string, p_starting_point)
$$
language sql;

select
	fn_mid('Amazing postgresql', 4);

create or replace
function fn_get_customers_by_city(p_city varchar) returns bigint as
$$
select
	count(*)
from
	customers
where
	city = p_city
$$
language sql;

select
	fn_get_customers_by_city ('London');

create or replace
function fn_api_customer_total_orders(p_customer_id bpchar) returns bigint as
$$
select
	count (*)
from
	orders
natural join customers
where
	customer_id = p_customer_id
$$language sql;

select
	fn_api_customer_total_orders('VINET');

create or replace
function fn_get_customer_largest_orders(p_customer_id bpchar) returns bigint as
$$
select
	max(order_amount)
from
	(
select 
orders.order_id,
sum((unit_price * quantity)- discount) as order_amount
from order_details
natural join orders
where orders.customer_id = p_customer_id
group by orders.order_id) as total_amount
$$
language sql;

select
	fn_get_customer_largest_orders('ALFKI');

create or replace
function fn_customer_most_orderd_product(p_customer_id bpchar) returns varchar as
$$
select
	product_name
from
	products
where
	product_id in
(
	select
		product_id
	from
		(
select 
product_id, 
sum(quantity) as total_quantity
from order_details
natural join orders
where orders.customer_id = p_customer_id
group by product_id
order by 2 desc
limit 1) as product_order) 
$$
language sql;

select
	fn_customer_most_orderd_product('CACTU');

create or replace
function fn_api_latest_order () returns orders as
$$
select
	*
from
	orders
order by
	order_date desc ,
	order_id desc
limit 1
$$
language sql;

select
	(fn_api_latest_order()).*;

select
	(fn_api_latest_order()).order_id;

select
	(fn_api_latest_order()).customer_id;

create or replace
function fn_api_employees_hire_date_by_year(p_year integer) returns setof employees as
$$
select
	*
from
	employees
where
	extract('year' from hire_date) = 2000
$$
language sql;

select
	fn_api_employees_hire_date_by_year('1992');

create or replace
function fn_api_products_total_amount_by(p_amount integer) returns setof products as 
$$
select
	*
from
	products
where
	product_id in(
select product_id from(
select product_id, sum((unit_price * quantity)-discount) as product_total_sale
from order_details group by product_id
having sum ((unit_price * quantity)-discount) > p_amount)as t1 )
$$ language sql
