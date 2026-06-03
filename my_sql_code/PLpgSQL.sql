CREATE OR replace
FUNCTION fn_api_products_max_price() RETURNS bigint AS 
$$
BEGIN
    RETURN max(unit_price)
FROM
    products;
END
$$
LANGUAGE plpgsql;

SELECT
    fn_api_products_max_price();
-- declaring variable;
--DECLARE
--mynum  integer :=1;
--first_name varchar (100) := 'Adnan';
--hire_date date := '2020-01-01';
--start_time timestamp :=NOW();
--emptyvar integer;
--BEGIN
--...
--END;;do
$$
DECLARE
mynum integer := 1;

first_name varchar (100) := 'Adnan';

hire_date date := '2020-01-01';

start_time timestamp := NOW();

emptyvar integer;

BEGIN;

raise notice 'my variables % % % % %'
,
mynum
,
first_name
,
hire_date
,
start_time
,
emptyvar;
END;

$$;

CREATE OR replace
FUNCTION function_name(int , int) RETURN int AS
$$
DECLARE
x alias FOR $1;

y alias fro $2;

BEGIN 
	...
END;

$$
LANGUAGE plpgsql;

CREATE OR replace
FUNCTION fn_sum1(int , int) RETURNS int AS 
$body$
DECLARE
ret integer;

BEGIN
ret := $1 + $2;

RETURN ret;
END;

$body$
LANGUAGE plpgsql;

SELECT
    fn_sum1(2, 2);

CREATE OR replace
FUNCTION fn_sum2(int , int) RETURNS int AS 
$body$
DECLARE
ret integer;

x alias FOR $1;

y alias FOR $2;

BEGIN
ret := x + y;

RETURN ret;
END;

$body$
LANGUAGE plpgsql;

SELECT
    fn_sum2(2, 2);

do
$$
DECLARE
variable_name table_name.column_name%TYPE;

empl_first_name employees.first_name%TYPE;

BEGIN;
END;

$$;

do
$$
DECLARE
product_title products.product_name%TYPE;

BEGIN
SELECT
    product_name
FROM
    products
INTO
    product_title
WHERE
    product_id = 1
LIMIT 1;

raise notice 'your product name is %'
,
product_title;
END;

$$;

do
$$
DECLARE
row_product record;

BEGIN
SELECT
    *
FROM
    products
INTO
    row_product
WHERE
    product_id = 1
LIMIT 1;

raise notice 'your product name is %'
,
row_product.product_name;
END;

$$;

CREATE OR replace
FUNCTION fn_my_sum_2 (
    IN x integer, IN y integer, OUT z integer
) AS
$$
BEGIN
z := x + y;
END;

$$
LANGUAGE plpgsql;

SELECT
    fn_my_sum_2(3, 4);

do 
$$
<<parent>>
DECLARE counter integer := 0;

BEGIN
counter := counter + 1;

raise notice 'the current value of counter is %'
,
counter;

DECLARE 
counter integer := 0;

BEGIN
counter := counter + 5;

raise notice 'the current value of counter at subblock is %'
,
counter;

raise notice 'the current value of counter at block is %'
,
parent.counter;
END;
END parent;

$$
LANGUAGE plpgsql;

CREATE OR replace
FUNCTION fn_api_orders_latest_top_10_orders() RETURNS setof orders AS
$$ 
BEGIN;

RETURN query 
	SELECT
    *
FROM
    orders
ORDER BY
    order_date DESC
LIMIT 10;
END;

$$ LANGUAGE plpgsql;

SELECT
    *
FROM
    fn_api_orders_latest_top_10_orders();
-- conditional statements;create or replace
FUNCTION fn_my_check(x integer DEFAULT 0, y integer DEFAULT 0) RETURNS text AS
$$
BEGIN
IF x > y THEN
	RETURN 'x > y';

elseif x = y THEN
	RETURN 'x = y';
ELSE 
	RETURN 'x < y';
END IF;
END;

$$
LANGUAGE plpgsql;

SELECT
    fn_my_check(2, 1);

CREATE OR replace
FUNCTION fn_api_products_category(price REAL) RETURNS text AS 
$$
BEGIN
IF price > 50 THEN
RETURN 'high';

elseif price > 25 THEN
RETURN 'medium';
ELSE
RETURN 'sweet_spot';
END IF;
END;

$$ LANGUAGE plpgsql;

SELECT
    fn_api_products_category(unit_price)
    ,
	*
FROM
    products
ORDER BY
    products.unit_price DESC
LIMIT 10;

CREATE OR replace
FUNCTION fn_my_check_value(x integer DEFAULT 0) RETURNS text AS
$$
BEGIN
CASE
    x
WHEN 10 THEN
RETURN 'value = 10';
WHEN 20 THEN 
RETURN 'value = 20';
ELSE 
RETURN 'no value found for x';
END CASE;
END;

$$
LANGUAGE plpgsql;

SELECT
    fn_my_check_value(90);

SELECT
    *
FROM
    orders o;

CREATE OR replace
FUNCTION fn_api_order_ship_via(p_ship_via SMALLINT) RETURNS text AS
$$
BEGIN 
CASE
    p_ship_via
WHEN 1 THEN
RETURN 'speedy';
WHEN 2 THEN
RETURN 'united';
WHEN 3 THEN 
RETURN 'federal';
ELSE
RETURN 'unknown';
END CASE;
END;

$$
LANGUAGE plpgsql;

SELECT
    fn_api_order_ship_via(ship_via)
    ,
	*
FROM
    orders o;

do
$$
DECLARE
total_amount NUMERIC;

order_type varchar(50);

BEGIN
SELECT
    sum((unit_price * quantity) - discount)
INTO
    total_amount
FROM
    order_details
WHERE
    order_id = 10248;

IF FOUND THEN
CASE
    WHEN total_amount > 200 THEN
order_type = 'plantinum';
WHEN total_amont = 200 THEN
order_type = 'gold';
ELSE
order_type = 'silver';
END CASE;

raise notice 'order amont, order type % %'
,
total_amount
,
order_type;
ELSE
raise notice 'no order found';
END IF;
END;

$$
LANGUAGE plpgsql;
--loop
do
$$
DECLARE 
i_counter integer = 0;

BEGIN 
loop
raise notice '%'
,
i_counter;

i_counter := i_counter + 1;

exit
WHEN i_counter = 5;
END loop;
END;

$$
LANGUAGE plpgsql;

do
$$
BEGIN 
FOR counter IN 1..10
loop
raise notice 'Counter : %'
,
counter;
END loop;
END;

$$
LANGUAGE plpgsql;

do
$$
BEGIN 
FOR counter IN reverse 10..1
loop
raise notice 'Counter : %'
,
counter;
END loop;
END;

$$
LANGUAGE plpgsql;

do
$$
BEGIN 
FOR counter IN 1..10 BY 4
loop
raise notice 'Counter : %'
,
counter;
END loop;
END;

$$
LANGUAGE plpgsql;

do 
$$ 
DECLARE i_counter int = 0;

BEGIN
loop
i_counter = i_counter + 1;

exit
WHEN i_counter >20;

CONTINUE
WHEN MOD(i_counter, 2) = 0;

raise notice '%'
,
i_counter;
END loop;
END;

$$
LANGUAGE plpgsql;

do
$$
DECLARE
arr1 int[] := ARRAY[1
,
2];

var int;

BEGIN
foreach var IN ARRAY arr1
loop
raise info '%'
,
var;
END loop;
END;

$$language plpgsql;
-- while loop
CREATE OR replace
FUNCTION dn_wile_loop_sum_all(x integer) RETURNS NUMERIC AS
$$
DECLARE 
counter integer := 1;

sum_all integer := 0;

BEGIN
while counter <= x
loop
sum_all := sum_all + counter;

counter := counter + 1;
END loop;

RETURN sum_all;
END;

$$ LANGUAGE plpgsql;

SELECT
    dn_wile_loop_sum_all(7);

CREATE OR replace
FUNCTION fn_api_products_sold_more_than_val(p_total_sales REAL)
RETURNS setof products AS 
$$
BEGIN
RETURN query
SELECT
    *
FROM
    products
WHERE
    product_id IN(
SELECT product_id FROM
(SELECT 
product_id,
sum((unit_price * quantity)-discount)
FROM order_details
GROUP BY product_id
HAVING sum((unit_price * quantity) - discount) > p_total_sales) AS filter_products);

IF NOT FOUND THEN
raise EXCEPTION 'no products was found for total sales > %'
,
p_total_sales;
END IF;
END;

$$ LANGUAGE plpgsql;

SELECT
    *
FROM
    fn_api_products_sold_more_than_val(100000);

CREATE OR replace
FUNCTION fn_api_products_by_name(p_pattern varchar)
RETURNS TABLE (
    productname varchar
    ,
unitprice REAL
) AS
$$
BEGIN 
RETURN query
SELECT
    product_name
    ,
	unit_price
FROM
    products
WHERE
    product_name LIKE p_pattern;
END;

$$ LANGUAGE plpgsql;

SELECT
    fn_api_products_by_name('P%');

CREATE OR replace
FUNCTION fn_api_get_all_orders_greater_than() RETURNS setof order_details AS 
$$
DECLARE 
r record ;

BEGIN
FOR r IN 
SELECT
    *
FROM
    order_details
WHERE
    unit_price > 100
loop
RETURN NEXT r;
END loop;

RETURN;
END;

$$
LANGUAGE plpgsql;

SELECT
    fn_api_get_all_orders_greater_than();

CREATE OR replace
FUNCTION fn_products_new_dec_oricing() 
RETURNS setof products 
AS
$$
DECLARE
    r record;

BEGIN
    FOR r IN 
        SELECT
    *
FROM
    products
    loop 
        CASE
        WHEN r.category_id IN (
            1, 2, 3
        ) THEN
                r.unit_price := r.unit_price * 0.90;
WHEN r.category_id IN (
    4, 5
) THEN 
                r.unit_price := r.unit_price * 0.80;
ELSE
                r.unit_price := r.unit_price * 1.20;
END CASE;

RETURN NEXT r;
END loop;

RETURN;
END;

$$ LANGUAGE plpgsql;

SELECT
    *
FROM
    fn_products_new_dec_oricing();

do
$$
DECLARE
rec record;

orderid SMALLINT = 10248;

BEGIN
	SELECT
    customer_id
    ,
	order_date
FROM
    orders
	INTO
    strict rec
WHERE
    order_id = orderid;

EXCEPTION
WHEN no_data_found THEN
raise EXCEPTION 'no order id was found %'
,
orderid;
END;

$$
LANGUAGE plpgsql
