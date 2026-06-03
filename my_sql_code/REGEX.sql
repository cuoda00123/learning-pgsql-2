select UPPER('navneet')

select LOWER('NAVNEET')

select initcap('at the end of this year')

select CHAR_LENGTH('i am navneet')

select TRIM('    navneet        ')

select 'navneet' similar to 'navneet'

select 'gungun' ~ 'Gungun'

select 'gungun' ~* 'Gungun'

select 'navneet' !~ 'gungun'

select 'Navneet' !~* 'gunGun'

select substring('My name is navneet i am a multi trillionare in future, may be 40 years from now.' from '.'); _

select substring('My name is navneet i am a multi trillionare in future, may be 40 years from now.' from '.*'); '%' 

select substring('My name is navneet i am a multi trillionare in future, may be 40 years from now.' from 'be.*'); be%

select substring('My name is navneet i am a multi trillionare in future, may be 40 years from now.' from '\w+'); 

select substring('My name is navneet i am a multi trillionare in future, may be 40 years from now.' from '\w+.$'); 

select substring('My name is navneet i am a multi trillionare in future, may be 40 years from now.' from '\d{2}'); 

select substring('My name is navneet i am a multi trillionare in future, may be 40 years from now.' from '\d{1,2} (a.m|p.m)'); 

select regexp_matches('Amazing #postgresql $sql #db', '#\w+', 'g')



















