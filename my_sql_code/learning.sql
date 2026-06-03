create extension if not exists hstore

create table table_hstore(
book_id serial primary key,
title varchar(100) not null,
book_info hstore
)


insert
	into
	table_hstore (title,
	book_info)
values ('title1' ,
'
"publisher" => "abc publisher",
"paper_cost" => "$10",
"e_cost" => "5.9"
'),('title1' ,
'
"publisher" => "xyz publisher",
"paper_cost" => "$15",
"e_cost" => "9.9"
')

select * from table_hstore th 










