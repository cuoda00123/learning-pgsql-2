-- Basic syntax
INSERT INTO table_name (column1, column2, column3)
VALUES (value1, value2, value3);

-- Basic UPDATE syntax
UPDATE table_name
SET column1 = value1,
    column2 = value2,
    column3 = value3
WHERE condition;

-- Basic DELETE syntax
DELETE FROM table_name
WHERE condition;

-- Syntax
INSERT INTO table_name (columns)
VALUES (values)
ON CONFLICT (conflict_column)
DO UPDATE SET column = value
   -- Ya: DO NOTHING

SELECT
    tablename,
    pg_size_pretty(pg_relation_size(tablename::regclass)) AS table_size,
    pg_size_pretty(
        pg_total_relation_size(tablename::regclass) -
        pg_relation_size(tablename::regclass)
    ) AS index_size,
    pg_size_pretty(pg_total_relation_size(tablename::regclass)) AS total_size
FROM pg_tables
WHERE schemaname = 'public'
ORDER BY pg_total_relation_size(tablename::regclass) DESC;


