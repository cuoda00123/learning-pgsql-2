-- cte = common table expression;with num as (
select
	*
from
	generate_series(1, 10) as id) 
select
	*
from
	num;

with cte_director_1 as (
select
	*
from
	movies m
inner join directors d on
	m.director_id = d.director_id
where
	d.director_id = 1
)
select
	*
from
	cte_director_1;

with cte_long_movies as (
select
	*
from
	movies m
where
	m.movie_length >= 120)
select
	*
from
	cte_long_movies;

with cte_long_movies as (
select
	movie_name,
	movie_length,
	(
case
		when movie_length < 100 then 'short'
		when m.movie_length <120 then 'medium'
		else 'long'
end
) from movies m )
select * from cte_long_movies 

with cte_total_revenue_director as 
(
select d.director_id , 
SUM(COALESCE(mr.revenues_domestic,0) + COALESCE(mr.revenues_international,0)) AS "Total_Revenues" 
from directors d 
inner join movies m on m.director_id = d.director_id 
inner join movies_revenues mr on mr.movie_id = m.movie_id 
group by 1
order by 2 desc nulls last
)
select d.director_id , d.first_name , d.last_name , cte."Total_Revenues" from cte_total_revenue_director cte
inner join directors d on d.director_id = cte.director_id 

-- recursive cte

with recursive series(list_num) as 
(
--non recursive statement
select 10
union all
--recursive statement
select list_num+5 from series
where list_num+5 <= 50
)
select list_num from series

create table items (
pk serial primary key,
name text not null,
parent int
)

insert into items (pk,name, parent) values 
(1, 'vegeies', 0),
(2, 'fruits', 0),
(3, 'apple', 2),
(4, 'banana',2)

select * from items

with recursive cte_tree as (
select name, pk, 1 as tree_level from items i where i.parent = 0
union
select ct.name || ' -> ' || i ."name" , i.pk , ct.tree_level+1 from items i 
join cte_tree ct on ct.pk = i.parent
)
select tree_level , name from cte_tree 











































































































)
from
	movies m
where
	m.movie_length >= 120)
select
	*
from
	cte_long_movies