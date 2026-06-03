select
	*
from
	orders o;
-- create idx on order table,, colm= ordr date;create index idx_orders_order_date on
orders (order_date);

create index idx_orders_ship_city on
orders (ship_city);

create index idx_orders_customer_id_order_id on
orders (order_id,
customer_id);

create index idx_shippers_company_name on
shippers(company_name);
-- unique index;create unique index idx_u_products_product_id on
products (product_id);

create unique index idx_u_employees_employee_id on
employees (employee_id);

create unique index idx_u_orders_order_id_customer_id on
orders (order_id,
customer_id);

create unique index idx_u_employees_employee_id_hire_date on
employees (employee_id,
hire_date);

select
	*
from
	employees e;

select
	*
from
	pg_indexes
where
	schemaname = 'public'
order by
	tablename ,
	indexname;

select
	*
from
	pg_indexes
where
	tablename = 'orders'
order by
	tablename ,
	indexname;

select
	pg_size_pretty(pg_indexes_size('orders'));

select
	pg_size_pretty(pg_indexes_size('suppliers'));

select
	*
from
	pg_stat_all_indexes
where schemaname = 'public' order by relname, indexrelname asc

select * from pg_am

explain select * from orders where order_id is not null

explain select * from orders where order_id = 1

explain select order_id from orders where order_id = 1
	
show work_mem

explain select * from orders natural join customers

create index idx_orders_order_date_on on orders  using hash (order_date)

select * from orders o order by o.order_date 

select * from suppliers s 

explain select * from suppliers s where s.supplier_id = 1

explain select company_name from suppliers s 
order by company_name 

explain analyze select * from orders  where order_id = 1  order by order_id 

explain select * from orders o where o.order_id = 10253

select pg_relation_size('orders')/8192.0

show seq_page_cost

show cpu_tuple_cost

show cpu_operator_cost

-- cost formula

pg_relation_size
seq_page_cost +
total_number_of_table_records
cpu_tuple_cost
+ total_number_of_table_records
cpu_operator_cost

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
