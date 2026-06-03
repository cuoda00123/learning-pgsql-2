select * from contacts_docs cd 

-- without idx = 1.915 ms
-- with idx = 0.092 ms
-- with idx_better = 0.042 ms

explain analyze select * from contacts_docs cd where body @> '{"first_name":"John"}'

create index idx_contacts_docs_body on contacts_docs using gin(body)

explain analyze select * from contacts_docs cd where body @> '{"first_name":"John"}'

select pg_size_pretty(pg_relation_size('idx_contacts_docs_body'::regclass)) as index_name

create index idx_contacts_docs_body_better on contacts_docs using gin(body jsonb_path_ops)

select pg_size_pretty(pg_relation_size('idx_contacts_docs_body_better'::regclass)) as index_name

explain analyze select * from contacts_docs cd where body @> '{"first_name":"John"}'

-- size 
-- idx_contacts_docs_body = 3664 kb
-- idx_contacts_docs_body_better = 2512 kb

