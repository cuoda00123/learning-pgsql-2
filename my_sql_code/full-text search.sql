select * from movies where movie_name like '%Star%'

select to_tsvector('washed')

select to_tsvector('washing')

select to_tsvector('The quick brown fox jumped over the lazy dog.')

SELECT to_tsvector('This is a test');
SELECT to_tsvector('This is an amazing story');
SELECT to_tsvector('PostgreSQL tsvector text search is very powerful');
SELECT to_tsvector('Walking & sitting');

select to_tsvector('The quick brown fox jumped over the lazy dog.')
@@ to_tsquery('foxes & jump')

create table docs(
doc_id serial primary key,
doc_text text,
doc_search_text tsvector
)

insert into docs (doc_text) values
('The five boxing wizards jump quickly.'),
('Pack my box with five dozen pepsi jugs.'),
('How vexingly quick daft zebras jump!'),
('Jackdaws love my big sphinx of quartz.'),
('Sphinx of black quartz, judge my vow.'),
('Bright vixens jump; dozy fowl quack.');


select * from docs

update docs 
set doc_search_text  = to_tsvector(doc_text)

select doc_id , doc_text from docs where doc_search_text @@ to_tsquery('jump & quick')

select doc_id , doc_text from docs where doc_search_text @@ to_tsquery('jump <-> quick')

select doc_id , doc_text from docs where doc_search_text @@ to_tsquery('jump <1> quick')

CREATE TABLE docs_presidents (
doc_id SERIAL PRIMARY KEY, president VARCHAR (100) NOT NULL,
title VARCHAR (250) NOT NULL,
speech_date DATE NOT NULL,
speech_text TEXT NOT NULL,
speech_text_search TSVECTOR
);

select * from docs_presidents dp 

update docs_presidents dp 
set speech_text_search = to_tsvector('english', dp.speech_text )

create index idx_gin_docs_president_speech_text_search on docs_presidents using gin(speech_text_search)

select president,title, dp.speech_date  from docs_presidents dp 
where dp.speech_text_search @@ to_tsquery('war & peace')

select president,title, dp.speech_date, ts_rank(dp.speech_text_search ,  to_tsquery('war <-> peace'),2)
as score  from docs_presidents dp 
where dp.speech_text_search @@ to_tsquery('war & peace')














