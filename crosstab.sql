create extension if not exists tablefunc

select * from pg_extension

create table scores(
score_id serial primary key,
name varchar(100),
subject varchar(100),
score numeric(4 ,2),
score_date date
)

INSERT INTO scores (name, subject, score, score_date) VALUES
('Adam', 'Math', 10, '2020-01-01'),
('Adam', 'English', 8, '2020-02-01'),
('Adam', 'History', 7, '2020-03-01'),
('Adam', 'Music', 9, '2020-04-01'),
('Linda', 'Math', 12, '2020-01-01'),
('Linda', 'English', 10, '2020-02-01'),
('Linda', 'History', 8, '2020-03-01'),
('Linda', 'Music', 6, '2020-04-01');

select * from scores;

select distinct(subject) from scores

SELECT * FROM  crosstab
(
	'
		select
			name,
			subject,
			score
		from scores
		order by 1 , 2
	'
) as ct
(
name varchar ,
English numeric ,
History numeric,
Math numeric,
music numeric
)

-- rainfall data

select * from PUBLIC.RAINFALLS R 

select * from crosstab (
'
	select 
		location,
		month,
		sum(raindays)::int
	from rainfalls
	group by location, month
	order by 1 , 2
'
) as ct
(
"Location" text,
"jan" INT,
"feb" INT,
"mar" INT,
"apr" INT,
"may" INT,
"jun" INT,
"jul" INT,
"aug" INT,
"sep" INT,
"oct" INT,
"nov" INT,
"dec" INT
)

select 
	r."location" ,
	sum(raindays) filter(where year = '2012') as "2012",
	sum(raindays) filter(where year = '2013') as "2013",
	sum(raindays) filter(where year = '2014') as "2014",
	sum(raindays) filter(where year = '2015') as "2015",
	sum(raindays) filter(where year = '2016') as "2016",
	sum(raindays) filter(where year = '2017') as "2017"
from public.rainfalls r 
group by "location" 
order by location

select 
	r."location" ,
	round (avg(raindays) filter(where year = '2012'),2) as "2012",
	round (avg(raindays) filter(where year = '2013'),2) as "2013",
	round (avg(raindays) filter(where year = '2014'),2) as "2014",
	round (avg(raindays) filter(where year = '2015'),2) as "2015",
	round (avg(raindays) filter(where year = '2016'),2) as "2016",
	round (avg(raindays) filter(where year = '2017'),2) as "2017"
from public.rainfalls r 
group by "location" 
order by location

select 
location,
json_object_agg(year , raindays order by year) as "mydata"
from rainfalls
group by location
order by location

select 
location,
json_object_agg(year, total_raindays order by year) as "mydata"
from
(
select 
location,
year,
sum(raindays) as total_raindays
from rainfalls
group by location , year
--order by location , year
) s
group by location
order by location 


CREATE OR REPLACE FUNCTION pivotcode (
	tablename VARCHAR,
	myrow VARCHAR,
	mycol VARCHAR,
	mycell VARCHAR,
	celldatatype VARCHAR
)
RETURNS VARCHAR
LANGUAGE PLPGSQL
AS
$$
DECLARE
	dynsql1 VARCHAR;
	dynsql2 VARCHAR;
	columnlist VARCHAR;

BEGIN

	dynsql1 := '
	SELECT STRING_AGG(
		DISTINCT ''_''||' || mycol || '||'' ' || celldatatype || ''',
		'',''
		ORDER BY ''_''||' || mycol || '||'' ' || celldatatype || '''
	)
	FROM ' || tablename;

	EXECUTE dynsql1 INTO columnlist;

	dynsql2 := '
	SELECT *
	FROM crosstab(
		''SELECT ' || myrow || ',' || mycol || ',' || mycell || '
		  FROM ' || tablename || '
		  GROUP BY 1,2
		  ORDER BY 1,2'',

		''SELECT DISTINCT ' || mycol || '
		  FROM ' || tablename || '
		  ORDER BY 1''
	)
	AS newtable (
		' || myrow || ' VARCHAR,
		' || columnlist || '
	);';

	RETURN dynsql2;

END;
$$;

select pivotcode (tablename , myrow , mycol , mycell ,celldatatype )

select pivotcode('rainfalls' , 'location', 'year' , 'sum(raindays)' , 'numeric')


	SELECT *
	FROM crosstab(
		'SELECT location,year,sum(raindays)
		  FROM rainfalls
		  GROUP BY 1,2
		  ORDER BY 1,2',

		'SELECT DISTINCT year
		  FROM rainfalls
		  ORDER BY 1'
	)
	AS newtable (
		location VARCHAR,
		_2012 numeric,_2013 numeric,_2014 numeric,_2015 numeric,_2016 numeric,_2017 numeric
	);







































