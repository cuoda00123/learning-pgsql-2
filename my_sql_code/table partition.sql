select * from products p 

create table master (
pk integer primary key,
tag text,
parent integer
)

--create table master_child() inherits (master)
--
--alter table master_child add constraint master_pk primary key (pk)
--
--select * from master
--
--select * from master_child
--
--insert into master (pk, tag, parent) values (1, 'pen' , 0)
--
--insert into master_child (pk, tag, parent) values (2, 'pencil' , 0)
--
--select * from only master
--
--select  * from only master_child
--
--update master set tag = 'monitor' where pk =2
--
--delete from master where pk = 2
--
--drop table master cascade

create table employees_range(
id bigserial,
birth_date date not null,
country_code varchar(2) not null 
) partition by range (birth_date)

select * from employees_range

create table employees_range_y2001 partition of employees_range
for values from ('2001-01-01') to ('2002-01-01')

insert into employees_range (birth_date, country_code) values
('2000-01-01', 'US'),
('2000-01-02', 'US'),
('2000-12-31', 'US'),
('2001-01-01', 'US');

select * from employees_range er;
select * from only employees_range er 

select * from employees_range_y2000 ery ;
select * from only employees_range_y2000 ery ;

select * from employees_range_y2001 ery ;
select * from only employees_range_y2001 ery ;

update employees_range er 
set birth_date = '2001-10-10'
where id =1

delete from employees_range 
where id = 1

-- partition by list

create table employees_list (
id bigserial,
birth_date date not null,
country_code varchar(2) not null
) partition by list (country_code)

create table employees_list_IN partition of employees_list
for values in ('In')

create table employees_list_eu partition of employees_list
for values in ('UK', 'DE', 'US', 'FR')

INSERT INTO employees_list (id, birth_date, country_code) VALUES
(1,'12000-01-01','In'),
(2, '2000-01-02','US'),
(3,'12000-12-31','UK'),
(4,'2001-01-01','DE'),
(5,'12000-12-31','In'),
(6,'2001-01-01','FR'),


SELECT * FROM employees_list;
SELECT * FROM employees_list_in;
SELECT * FROM employees_list_eu;

SELECT * from only employees_list;
SELECT * from only employees_list_in;
SELECT * from only employees_list_eu;

update employees_list el set country_code = 'In'
where id = 4

-- partition by hashes

create table employees_hash(
id bigserial,
birth_date date not null,
country_code varchar(2) not null
) partition by hash (id)

create table employees_hash_1 partition of employees_hash
for values with (modulus 3, remainder 0)

create table employees_hash_2 partition of employees_hash
for values with (modulus 3, remainder 1)

create table employees_hash_3 partition of employees_hash
for values with (modulus 3, remainder 2)

INSERT INTO employees_hash (id, birth_date, country_code) VALUES
(1,'2000-01-01', 'US'),
(2,'12000-01-02', 'US'),
(3,'2000-12-31', 'UK');

SELECT * FROM employees_hash;
SELECT * FROM employees_hash_1;
SELECT * FROM employees_hash_2;
SELECT * FROM employees_hash_3;

SELECT * from only employees_hash;
SELECT * FROM only employees_hash_1;
SELECT * from only employees_hash_2;
SELECT * from only employees_hash_3;

create table employees_list_default partition of employees_list default

create table t1 (a int , b int) partition by range (a)

create table t1p1 partition of t1 for values from (0) to (100)

create table t1p2 partition of t1 for values from (200) to (300)

insert into t1 (a,b) values (100,150)

select * from only t1

select * from only t1p1

select * from only t1p2

rollback; 
begin transaction;
	alter table t1 detach partition t1p1;
	alter table t1 attach partition t1p1 for values from (0) to (200);
commit transaction;


--create unique index idx_uniq_employees_list_id on employees_list(id)

create unique index idx_uniq_employees_list_id on employees_list(id, country_code)

show enable_partition_pruning;

select * from employees_list el 































