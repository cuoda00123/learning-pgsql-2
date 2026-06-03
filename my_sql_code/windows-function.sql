create table trades (
 region text,
 country text,
 year int,
 imports numeric(50, 0),
 exports numeric (50,
0)
 );

select
	*
from
	trades;

select
	count(*)
from
	trades t;

select
	min(imports),
	max(imports),
	AVG(t.imports)
from
	trades t;

select
	distinct(country)
from
	trades;

select
	region,
	round(MIN(imports)/ 1000000, 0) as min,
	round(MAX(imports)/ 1000000, 0) as max,
	round(AVG(imports)/ 1000000, 0) as avg
from
	trades t
group by
	region;

select
	region,
	AVG(imports)
from
	trades t
group by
	region;

select
	region,
	round(AVG(imports)/ 1000000000, 0)
from
	trades
group by
	rollup(region);

select
	region,
	country,
	round(AVG(imports)/ 1000000000, 2)
from
	trades t
where
	t.country in ('USA', 'Argentina', 'Singapore', 'Brazil')
group by
	rollup(region, country)
order by
	1;

select
	region,
	country,
	round(AVG(imports)/ 1000000000, 2)
from
	trades t
where
	t.country in ('USA', 'India', 'Singapore', 'Brazil')
group by
	cube(region, country)
order by
	1;

select
	region,
	country,
	round(AVG(imports)/ 1000000000, 2)
from
	trades t
where
	t.country in ('USA', 'India', 'Singapore', 'Brazil')
group by
	grouping sets((), region, country);

explain
select
	region,
	country,
	round(AVG(imports)/ 1000000000, 2)
from
	trades t
where
	t.country in ('USA', 'India', 'Singapore', 'Brazil')
group by
	grouping sets((), region, country);

select
	region ,
	avg(exports) as avg_all,
	AVG(exports) filter (
	where year < 1995) as avg_old,
	avg(exports) filter (
	where year >= 1995) as avg_new
from
	trades t
group by
	rollup (region);

select
	AVG(imports)
from
	trades t;

select
	country,
	year,
	t.imports ,
	exports,
	AVG(exports) over() as avg_exports
from
	trades t;

select
	country,
	year,
	imports,
	exports,
	AVG(exports) over(partition by country) as avg_exports
from
	trades t;

select
	country,
	year,
	exports,
	MIN(exports) over (partition by country
order by
	year)
from
	trades
where
	year > 2001
	and country in('USA', 'India');

select
	country,
	year,
	exports ,
	MIN(exports) over (partition by country
order by
	year rows between 1 preceding and 1 following) as avg_moving
from
	trades t
where
	year between 2001 and 2010
	and country in ('India', 'USA');

select
	* ,
	array_agg(x) over (
	order by x)
from
	generate_series(1, 3) as x;

select
	* ,
	array_agg(x) over (
	order by x rows between current row and unbounded following)
from
	generate_series(1, 3) as x;

select
	* ,
	array_agg(x) over (
	order by x rows between unbounded preceding and 0 following)
from
	generate_series(1, 3) as x;

select
	* ,
	array_agg(x) over (
	order by x rows between unbounded preceding and 2 following)
from
	generate_series(1, 5) as x
	
	
select * , 
x/3 as y,
array_agg(x) over (order by x rows between 1 preceding and 1 following) as rows1,
array_agg(x) over (order by x range between 1 preceding and 1 following) as range1
from generate_series(1, 10) as x
	
--window function

select * from trades t 

select country, year, exports, MIN(exports) over (order by year),
MAX(exports) over(w)
from trades where country = 'India' and "year" >2000
window w as (order by year)
	
select year,exports, rank() over (order by exports desc) as r
from trades t where t.country = 'India'
	
select year, exports, ntile(4) over (order by exports)
from trades t 
where t.country = 'India' and t."year" > 2000
	
select country, year, exports, ntile(4) over (partition by country order by exports)
from trades t 
where t.country in ('USA', 'India', 'France') and t."year" > 2000
	
select year, country, exports, lead(exports, 2) over (order by year)
from trades where country = 'India'
	
select year, country, exports, lag(exports, 2) over (order by year)
from trades where country = 'India'

select year, country, exports, lead(exports, 2) over (partition by country  order by year)
from trades where country in ('India' , 'USA', 'France')
	
select 
country, year,imports ,  first_value(t.imports ) over(order by year)
from trades t where t.country = 'India'
	
select 
country, year,imports ,  last_value(t.imports ) over(order by year)
from trades t where t.country = 'India'
	
select 
country, year,imports ,  last_value(t.imports ) over(order by year rows between unbounded preceding and unbounded following)
from trades t where t.country = 'India'
	
select 
country, year,imports ,  nth_value(t.imports,2 ) over(order by year)
from trades t where t.country = 'India'
	
select 
country, year,imports ,  first_value(t.imports ) over( partition by country order by year)
from trades t where t.country in ('India', 'USA', 'France') and year > 2014
	
select year, imports, row_number() over(order by imports desc) from trades t where t.country = 'India'

select * from (select country, year, imports, row_number() over(partition by country order by year) from trades) as t
where row_number = 4
	
select country , corr(imports, exports)
from trades t where country in ('India', 'USA', 'China' , 'France') group by country order by 2 desc nulls last	
	

	
	
	
	
	
	
	
	
	
	
	