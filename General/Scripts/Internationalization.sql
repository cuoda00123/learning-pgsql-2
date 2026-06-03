create database database_utf8
with owner "navneet"
encoding 'utf8'
LC_COLLATE = 'en_US.UTF-8'
LC_CTYPE = 'en_US.UTF-8'
template template0


CREATE DATABASE database_kr_utf8
WITH OWNER "navneet"
ENCODING 'UTF8'
LOCALE_PROVIDER icu
ICU_LOCALE 'ko-KR'
TEMPLATE template0;

show server_encoding

show client_encoding

