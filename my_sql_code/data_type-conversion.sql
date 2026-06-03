select current_database()

select * from movies where movie_id  = 1

select * from movies where movie_id  = '1'

select * from movies where movie_id  = integer '1'

select to_char()

create domain positive_numeric int not null check(value>0)

select current_database()

create type address as (
city varchar(50),
country varchar(50)
)

create table companies(
comp_id serial primary key,
address address
)

insert into companies(address) values(row('begusarai' ,'India'))

select * from companies

create type currency as enum ('USD', 'EUR' , 'INR')
 
select 'USD' :: currency

alter type currency add value 'PKR' after 'INR'

create table stocks (
stock_id serial primary key,
stock_currency currency
)




















