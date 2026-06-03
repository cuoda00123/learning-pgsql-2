create table players (
    player_id serial primary key
    ,
name varchar (100)
);

create table players_audits(
player_audit_id serial primary key,
player_id int not null,
name varchar(100) not null ,
edit_dates timestamp not null
);

create or replace
function fn_players_name_changes_log()
returns trigger
language plpgsql
as
$$
begin
	if new.name <> old.name then
		insert
    into
    players_audits(player_id, name, edit_dates)
values
		(
    old.player_id
    , old.name
    , now()
);
end if;

return new;
end;

$$;

create trigger trg_players_name_changes
	before
update
    on
    players
	for each row 
	execute function fn_players_name_changes_log();

insert
    into
    players (name)
values ('navneet')
,('gungun');

select
    *
from
    players p;

update
    players p
set
    name = 'bulbul'
where
    player_id = 2;

select
    *
from
    players_audits pa;

create table t_temprature (
    id_temperature_log serial primary key
    ,
add_date TIMESTAMP
    ,
temprature numeric
);

create or replace
function fn_temperature_value_check_at_insert()
returns trigger
language plpgsql
as
$$
begin
    if new.temprature < -30 then
        new.temprature = 0;
end if ;

return new;
end;

$$;

drop trigger trg_temp_val_check_at_insert on
t_temprature;

create trigger trg_temp_val_check_at_insert
before
insert
    on
    t_temprature
for each row
execute function fn_temperature_value_check_at_insert();

CREATE OR REPLACE FUNCTION fn_trigger_variables_display()
RETURNS TRIGGER
LANGUAGE PLPGSQL
AS
$$
BEGIN
    RAISE NOTICE 'TG_NAME: %', TG_NAME;
    RAISE NOTICE 'TG_RELNAME: %', TG_RELNAME;
    RAISE NOTICE 'TG_TABLE_SCHEMA: %', TG_TABLE_SCHEMA;
    RAISE NOTICE 'TG_TABLE_NAME: %', TG_TABLE_NAME;
    RAISE NOTICE 'TG_WHEN: %', TG_WHEN;
    RAISE NOTICE 'TG_LEVEL: %', TG_LEVEL;
    RAISE NOTICE 'TG_OP: %', TG_OP;
    RAISE NOTICE 'TG_NARGS: %', TG_NARGS;
    RAISE NOTICE 'TG_ARGV: %', TG_ARGV; -- Fixed variable here

    RETURN NEW; -- Trigger functions must return a value
END;
$$;

create trigger trg_trigger_variables_display
after INSERT 
on t_temprature
for each row
execute procedure fn_trigger_variables_display()

insert INTO t_temprature (add_date , temprature) values
('2026-05-07', -6) 

select * from PUBLIC.T_TEMPRATURE TT 

create TABLE test(
test_id serial primary key,
value int
)

insert into test (value) VALUES (1) , (2)

create or replace function fn_generic_cancel_op()
returns trigger
language plpgsql
as
$$
begin
    if tg_when = 'after' then
        raise exception 'you are not allowed to % rows in %.%', 
        tg_op, tg_table_schema, tg_table_name;
    end if;

    raise notice ' % on rows in %.% wont happen',
    tg_op, tg_table_schema, tg_table_name;
    
    return null;
end;
$$

-- create audit trigger

CREATE table audit(
ind int
)

alter table audit
rename column ind to id

create table audit_log(
username text,
add_time timestamp,
table_name text,
operation  text,
row_before json,
row_after json
)


create or replace function fn_audit_trigger()
returns trigger
language plpgsql
as
$$
declare
    old_row json = null;
    new_row json = null;

begin

    if  tg_op in ('delete' , 'update') then
        old_row = row_to_json(old);
    
    end if;

    if tg_op in ('insert' , 'update') then
        new_row = row_to_json(new);
    end if;

    insert into audit_log( 
    username, 
    add_time,
    table_name,
operation,
row_before,
row_after) values
(session_user,  current_timestamp at time zone 'utc' , tg_table_schema || '.' || tg_table_name , tg_op , old_row , new_row);


    return new;  
end;
$$

create trigger trg_audit_trigger
after insert or update or delete
on audit
for each row
execute function fn_audit_trigger();

insert into audit(id) VALUES (1)

select * from audit

select * from audit_log

-- conditional triggers

create table my_task (
task_id serial primary key,
task text
)

create or replace function fn_cancel_with_message()
returns trigger
language plpgsql
as
$$
begin
    raise exception '%' , tg_argv[0];
    return null;
end;
$$

create trigger trg_no_update_on_friday_afternoon
before insert or UPDATE  or DELETE
on my_task
for each statement
when(
    extract('dow' from current_timestamp) = 5
    and current_time > '12:00'
)
execute function fn_cancel_with_message('no update are allowed in friday afternoon')

create table pk_table(
id serial primary key,
t text
)

insert into pk_table (t) values ('t1'), ('t2')

create or replace function fn_generic_cancel_op()
returns trigger
language plpgsql
as
$$
begin
    if tg_when = 'after' then
        raise exception 'you are not allowed to % rows in %.%', 
        tg_op, tg_table_schema , tg_table_name;
    end if;

    raise notice '% on rows in %.% wont happen',
        tg_op , tg_table_schema , tg_table_name;
    
    return null;
end;
$$

create trigger disallow_pk_change
after update of id
on pk_table
for each row
execute function fn_generic_cancel_op();

create table audit_ddl(
audit_ddl_id serial primary key,
username text,
ddl_event text,
ddl_command text,
ddl_add_time timestamptz
)

create or replace function fn_event_audit_ddl()
returns event_trigger
language plpgsql
security definer
as 
$$
begin
    insert into audit_ddl(username ,ddl_event , ddl_command , ddl_add_time)
    values(session_user , tg_event , tg_tag , now());
    
    raise notice 'ddl activity added!';
end;
$$


CREATE event trigger trg_event_audit_ddl
on ddl_command_start
execute function fn_event_audit_ddl()

CREATE event trigger trg_event_audit_ddl
on ddl_command_start
when tag in ('create table')
execute function fn_event_audit_ddl()

select * from audit_ddl

create table audit_ddl_test(
id int
)

select * from audit_ddl


create or replace function fn_envt_abort_create_table_function()
returns event_trigger
language plpgsql
security definer
as
$$
declare
current_hour int = extract('hour' from now());
begin
    if current_hour between 9 and 16 then
        raise exception 'tables are not allowed to be created between 9am-4pm';
    end if;
end;
$$


create event trigger trg_event_abort_create_table_function
on ddl_command_start
when tag in ('CREATE TABLE')
EXECUTE function fn_envt_abort_create_table_function()

CREATE TABLE ddl_t2()























