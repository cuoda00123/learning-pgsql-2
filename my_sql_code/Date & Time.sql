show DateStyle

set DateStyle = 'ISO', "DMY"

select to_date('2026-04-09', 'yyyy-mm-dd')

select  to_date('20260409', 'yyyymmdd')

select to_timestamp('2026-04-10 09:02:34' , 'yyyy-mm-dd hh-mi-ss')

select to_timestamp('2026-04-10 09:02:34' , 'YYYY-MM-DD HH-MI-SS')

select current_timestamp

select to_char('2026-04-09 09:11:05.030 +0530'::timestamptz , 'YYYY Month DD hh:ss')

select movie_name, release_date, to_char(release_date , 'fmmonth, ddth, yyyy') from movies

select make_date(2026, 4 , 9)

select make_time(2,3,4)

select make_timestamp(2026, 04, 09, 10, 41, 34)

select make_interval(2026, 04, 0, 09, 10, 53, 34)

select make_timestamptz(2026, 04, 09, 10, 53, 34)

select * from pg_timezone_names

select make_timestamptz(2026, 04, 09, 10, 53, 34, 'Atlantic/Faroe')

select extract ('day' from current_timestamp) as today

select '20260409'::date + 10

select '23:59:59'+ interval '10 minutes'

select now() , transaction_timestamp() , statement_timestamp() , clock_timestamp()

select timeofday()

select age(now() , '2009-8-27')

select age(timestamp '2026-4-10', timestamp '2022-5-13' )

select extract(epoch from timestamptz '2026-04-10') as "difference in seconds"

select (extract (epoch from timestamptz '2026-04-10') - extract(epoch from timestamptz'2022-10-20'))/60/60/24


select (extract(epoch from timestamptz '2026-04-12')- extract (epoch from timestamptz '2022-10-20'))/60/60/24 as "Epoch",
 		timestamptz '2026-04-10 09:04:35' - timestamptz '2022-10-20 6:6:19' as "Timestamptz'",
 		age(timestamptz '2026-04-10 09:04:35', timestamptz '2022-10-20 6:6:19') as "age"
 		
select * from pg_timezone_names

select * from pg_timezone_abbrevs

show time zone













































