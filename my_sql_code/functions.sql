-- sql functions;create or replace
function my_sum(int, int)
returns int as
'
select $1+$2
' language sql;

select
	my_sum(1, 2);

select
	$$ hii i'm navneet $$;
-- function return no value


-- default parameter value

create or replace function fn_sum_3 (x int, y int default 10, z int default 10) returns integer as
$$ 
select x + y + z
$$
language sql









