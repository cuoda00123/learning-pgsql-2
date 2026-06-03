select
	'{"title":"The lord of a wings"}';

select
	'{"title":"The lord of a wings"}'::json;

select
	'{"title":"The lord of a wings"}'::jsonb;

create table books (
book_id serial primary key ,
book_info jsonb
);

insert
	into
	books(book_info)
values ('{"title":"title1", "author":"author1"}');

select
	*
from
	books;

insert
	into
	books(book_info)
values ('{"title":"title2", "author":"author2"}'),
 ('{"title":"title3", "author":"author3"}'),
  ('{"title":"title4", "author":"author4"}'),
   ('{"title":"title5", "author":"author5"}');

select
	book_info->'title' as "title" ,
	book_info->>'author' as "Author"
from
	books;

select
	book_info->'title' as "title" ,
	book_info->>'author' as "Author"
from
	books
where
	book_info->>'author' = 'author1';

insert
	into
	books (book_info)
values('{"title":"title10", "author":"author10"}'),
('{"title":"title10", "author":"author10"}');

update
	books
set
	book_info = book_info || '{"author":"gungun"}'
where
	book_info->>'author' = 'author1'
returning *;

select
	*
from
	books;

update
	books
set
	book_info = book_info || '{"best_seller":true}'
where
	book_info->>'author' = 'gungun' returning *;

update
	books
set
	book_info = book_info || '{"category":"science", "pages":1000}'
where
	book_info->>'author' = 'gungun' returning *;

update
	books
set
	book_info = book_info - 'best_seller'
where
	book_info->>'author' = 'gungun' returning *;

update
	books
set
	book_info = book_info || '{"location":["Begusarai", "sharsa"]}'
where
	book_info->>'author' = 'gungun' returning *;

update
	books
set
	book_info = book_info #-'{location, 1}'
where
	book_info->>'author' = 'gungun' returning *;

select
	*
from
	directors;

select
	row_to_json(directors)
from
	directors;

select
	row_to_json(t)
from
	(
	select
		d.director_id ,
		d.first_name ,
		d.last_name ,
		d.nationality
	from
		directors d ) as t;

select
	d.director_id ,
	d.first_name,
	d.last_name ,
	(
	select
		json_agg(x) as all_movies
	from
		(
		select
			movie_name
		from
			movies m
		where
			m.director_id = d.director_id ) as x)
from
	directors d;

select
	json_build_array(1, 2, 3, 4, 5, 6, 'hi');

select
	jsonb_build_object(1, 2, 3, 4, 5, 6, 7, 'gungun');

select
	json_object('{name, email}', '{"navneet", "navneet@gungun.com"}');

create table directors_docs(
id serial primary key,
docs jsonb
);

insert
	into
	directors_docs(docs)
select
	row_to_json(a)::jsonb
from
	(
	select
		d.director_id ,
		d.first_name ,
		d.last_name ,
		d.date_of_birth ,
		d.nationality,
		(
		select
			json_agg(x) as all_movies
		from
			(
			select
				movie_name
			from
				movies m
			where
				m.director_id = d.director_id ) as x)
	from
		directors d ) as a
		
select * from directors_docs

select * , jsonb_array_length(docs->'all_movies') as total_movies from directors_docs

select *, jsonb_object_keys(docs) as keys from directors_docs

select j.key, j.value  from directors_docs , jsonb_each(directors_docs.docs) j

select * from directors_docs where docs ->'first_name' ? 'Jhon'

select * from directors_docs dd where dd.id  = 1

select * from directors_docs dd where dd.docs @> '{"first_name":"Jhon"}'

select * from directors_docs dd where dd.docs @> '{"director_id":1}'

select * from directors_docs where docs -> 'all_movies' @> '[{"movie_name":"Toy Story"}]'

select * from directors_docs dd where docs ->> 'first_name' like 'J%'

select * from directors_docs dd where (dd.docs ->> 'director_id')::integer > 2



















