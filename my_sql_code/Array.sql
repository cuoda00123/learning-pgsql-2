select
	int4range(1, 6),
	numrange(1.21, 6.87, '[]'),
	daterange('20260412', '20260901', '()'),
	tsrange(localtimestamp, localtimestamp + interval '8 days', '(]');

select
	array[1,
	2,
	3] as "integer value",
	array[2.24::float] as "floating numbers",
	array[current_date,
	current_date + 5]
	
SELECT
ARRAY [1,2,3,4]=ARRAY [1,2,3,4] AS "Equality",
ARRAY [1,2,3,4]<>ARRAY [2,3,4,5] AS "Not Equal to",
ARRAY [1,2,3,4]<ARRAY [2,3,4,5] AS "Less than",
ARRAY [1,2,3,4] <= ARRAY [2,3,4,5] AS "Less than and equal to",
ARRAY [1,2,3,4] > ARRAY [2,3,4,5]  AS "Greater than",
ARRAY [1,2,3,4] >= ARRAY [2,3,4,5] AS "Greater than and equal to"


select
array [1,2,3,4] @> array[2,3,4] as "Contains",
array ['a','b'] <@ array['a','b'] as "Contained by",
array[1,2,3,4] && array[2,3,4] as "Is overlap"


select array [1,2,3] || array [4,5,6] as "Combine array"

select array_cat(array[1,2,3], array[4,5,6])

select array_ndims(array[[1,2,3],[4,5,6]])

select array_dims(array[[1,2,3],[4,5,6]])

select array_length(array[[1,2,3],[4,5,6]],2)

select array_lower(array[[1,2,3],[4,5,6]],2)

select array_upper(array[1,2,3],1)

select cardinality(array[[1], [2],[3], [4]])

select array_append(array[1,2,3],4)

select array_prepend(1,array[2,3,4])

select array_remove(array[1,2,3,4],4)

select array_replace(array[1,2,3,4],2,10)

select array_replace(array[1,2,2,2,3,4],2,10)

select 20 in (1,2,20,40)

select 25 in (1,2,20,40)

select 20 not in (1,2,20,40)

select 25 not in (1,2,20,40)

select 25 =  all (array[2,3,25,25])

select 25 = all(array[25,25,25,25])

select 25= any(array[1,2,25])

select 25 = any(array[1,2,3,4])

select 25 = any(array[1,2,25,null])

select 25 <> any(array[1,2,25,null])

select 25= some(array[1,2,3])

select 25= some(array[1,2,3,25])

select string_to_array('1,2,3,4',',')

select string_to_array('1,2,3,4,abc', ',','abc')

select array_to_string(array[1,2,3,4], '|')

select array_to_string(array[1,2,3,null,4],'|','Empty_data')











































































