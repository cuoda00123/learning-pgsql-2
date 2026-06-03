create sequence if not exists test_seq_smallint as smallint

create sequence seq_asc

select nextval('seq_asc')

create sequence seq_des
increment -1 
minvalue 1
maxvalue 3
start 3
cycle

select nextval('seq_des')

drop sequence test_seq

create table users(
user_id serial primary key,
username varchar(50)
)

insert into users(username) values ('gungun')

select * from users