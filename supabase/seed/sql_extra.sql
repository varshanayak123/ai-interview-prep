insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, v.round, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  -- ============ ROUND 1: FUNDAMENTALS ============
  (1, 'SQL vs NoSQL', 'easy',
   'What is the difference between relational (SQL) and NoSQL databases? Give examples of each and say when you would choose a relational database.',
   array['relational databases use tables, a defined schema and relationships', 'they support joins and ACID transactions', 'NoSQL types: document, key-value, column family and graph', 'NoSQL often offers a flexible schema and easier horizontal scaling', 'choose relational for structured, related data that needs consistency', 'many systems use both'],
   'Should explain both models with examples and give a reasoned rule for choosing.'),

  (1, 'Creating and Altering Tables', 'easy',
   'How do you create a table with columns, data types, a primary key and constraints? How do you add or drop a column with ALTER TABLE, and what should you consider before changing a table that already holds data?',
   array['CREATE TABLE with column definitions and types', 'PRIMARY KEY, NOT NULL, DEFAULT and FOREIGN KEY constraints', 'ALTER TABLE ADD COLUMN and DROP COLUMN', 'adding a NOT NULL column to a populated table needs a default or a backfill', 'dropping a column loses data, so back up first', 'schema changes on big tables can lock them'],
   'Should show CREATE TABLE and ALTER TABLE correctly and mention the risks of changing live data.'),

  (1, 'Expressions and Aliases', 'easy',
   'How do you calculate values in a SELECT, such as a total price from quantity and unit price, or a full name from two columns? Explain column aliases, string concatenation and what happens to arithmetic with NULL.',
   array['expressions can use columns, operators and functions in SELECT', 'AS creates an alias for a column or table', 'concatenation with || or CONCAT depending on the database', 'arithmetic with NULL gives NULL', 'COALESCE replaces NULL before calculating', 'aliases usually cannot be used in WHERE'],
   'Should show a calculated column with an alias and explain NULL propagation.'),

  (1, 'Sorting Results', 'easy',
   'How does ORDER BY work with several columns, ascending and descending order, and NULL values? Can you sort by a column that is not in the SELECT list?',
   array['columns are sorted in the order listed', 'ASC is the default, DESC reverses', 'NULL ordering differs between databases', 'NULLS FIRST and NULLS LAST where supported', 'you can order by expressions and columns not selected (without DISTINCT)', 'without ORDER BY the row order is not guaranteed'],
   'Should explain multi-column sorting and the lack of a guaranteed order without ORDER BY.'),

  (1, 'Pattern Matching', 'easy',
   'How does LIKE work? Explain the wildcards, case sensitivity differences between databases, ILIKE, and why a leading wildcard is slow.',
   array['% matches any number of characters, _ matches one', 'ESCAPE for literal wildcards', 'case sensitivity depends on the database and collation', 'ILIKE in PostgreSQL is case-insensitive', 'a leading % usually cannot use a normal index', 'full-text search is better for word searching'],
   'Should explain both wildcards and the performance cost of a leading wildcard.'),

  (1, 'DISTINCT vs GROUP BY', 'medium',
   'When do DISTINCT and GROUP BY give the same result? When would you choose one over the other?',
   array['both can remove duplicate rows', 'DISTINCT applies to the whole selected row', 'GROUP BY is needed when you aggregate', 'COUNT(DISTINCT column) counts unique values', 'performance is often similar, and the planner may treat them alike', 'choose by clarity of intent'],
   'Should explain that GROUP BY adds aggregation and DISTINCT is simple de-duplication.'),

  (1, 'Joining Three Tables', 'medium',
   'How would you list each order with the customer name and the product names, using the tables customers, orders, order_items and products? Explain the join conditions and what changes if some orders have no items.',
   array['chain joins, each with an ON condition on a foreign key', 'aliases keep the query readable', 'one order with many items repeats the order columns per item', 'LEFT JOIN keeps orders that have no items', 'select only the columns you need', 'check row counts after joining'],
   'Should write a correct join chain and explain row multiplication and LEFT JOIN.'),

  (1, 'Cartesian Products', 'medium',
   'What is a cartesian product and how does it happen accidentally? How can you recognise it in the results and prevent it?',
   array['every row of one table is combined with every row of the other', 'caused by a missing or wrong join condition', 'row count equals the product of both table sizes', 'old comma-join syntax makes it easy to forget the condition', 'prefer explicit JOIN ... ON', 'CROSS JOIN is the intentional version'],
   'Should explain the cause, the symptom of huge row counts and the prevention.'),

  (1, 'Filtering by Dates', 'medium',
   'How do you correctly filter rows for one calendar day or one month when the column is a timestamp? Why can BETWEEN give wrong results?',
   array['a timestamp includes a time of day', 'BETWEEN includes the end value only at midnight', 'use >= start and < the next day or month', 'avoid wrapping the column in a function so an index can be used', 'time zones affect which day a moment belongs to', 'half-open ranges are safe'],
   'Must give the half-open range pattern and explain the BETWEEN pitfall.'),

  (1, 'Auto-increment and Sequences', 'easy',
   'How do databases generate unique ids automatically? Compare AUTO_INCREMENT, IDENTITY, SERIAL and sequences, and mention gaps and UUIDs.',
   array['identity columns or sequences supply the next number', 'syntax varies by database', 'gaps can appear after rollbacks or deletes', 'do not rely on contiguous ids', 'get the new id with RETURNING or LAST_INSERT_ID style features', 'UUIDs are an alternative for globally unique ids'],
   'Should explain the mechanism, that gaps happen, and one alternative.'),

  (1, 'Subquery in WHERE', 'medium',
   'How would you find employees who earn more than the average salary? Show a subquery and explain scalar subqueries and what happens if the subquery returns more than one row.',
   array['WHERE salary > (SELECT AVG(salary) FROM employees)', 'a scalar subquery returns exactly one value', 'more than one row causes an error with a plain comparison', 'IN, ANY and ALL handle several values', 'a correlated version can compare with the department average', 'a window function is another approach'],
   'Should show the subquery correctly and explain the single-row requirement.'),

  (1, 'Logical Order of Execution', 'medium',
   'In what logical order does a database process the clauses of a SELECT query? Why can you not use a column alias in WHERE but can in ORDER BY?',
   array['FROM and JOIN first', 'then WHERE', 'then GROUP BY and HAVING', 'then SELECT (aliases are created here) and DISTINCT', 'then ORDER BY', 'then LIMIT', 'window functions run after grouping and before the final sort'],
   'Must give the logical order and use it to explain the alias rule.'),

  (1, 'INSERT from SELECT and Upserts', 'medium',
   'How do you copy rows from one table to another with INSERT ... SELECT? Explain multi-row inserts and what an upsert is.',
   array['INSERT INTO target (columns) SELECT ... FROM source', 'multi-row VALUES inserts reduce round trips', 'batching improves performance', 'an upsert inserts or updates when a key already exists', 'INSERT ... ON CONFLICT in PostgreSQL, ON DUPLICATE KEY UPDATE in MySQL, MERGE elsewhere', 'a unique constraint is required'],
   'Should show INSERT ... SELECT and explain the upsert idea.'),

  (1, 'Many-to-Many Relationships', 'medium',
   'How do you model a many-to-many relationship such as students and courses? Describe the junction table, its keys and how you query it.',
   array['a junction table with two foreign keys', 'composite primary key or a surrogate key plus a unique pair constraint', 'extra columns such as enrolled_at belong in the junction table', 'join through the junction table to reach both sides', 'index both foreign key columns', 'cascade or restrict rules on delete'],
   'Should describe the junction table and a correct join across it.'),

  (1, 'SQL Style and Naming', 'easy',
   'What conventions make SQL easier to read and maintain? Discuss naming tables and columns, formatting, avoiding SELECT *, and comments.',
   array['consistent naming such as snake_case', 'meaningful table aliases', 'one clause per line and consistent indentation', 'avoid SELECT * in application code', 'comment tricky logic', 'keep schema changes in version control'],
   'Should list practical conventions with reasons.'),

  -- ============ ROUND 2: INTERMEDIATE ============
  (2, 'Upsert and MERGE', 'medium',
   'How do you insert a row if it does not exist or update it if it does? Compare INSERT ... ON CONFLICT, ON DUPLICATE KEY UPDATE and MERGE, and explain why a select-then-insert approach is risky.',
   array['a unique constraint defines the conflict', 'an atomic upsert avoids race conditions', 'DO NOTHING versus DO UPDATE', 'EXCLUDED or VALUES refer to the proposed row', 'MERGE can also delete and has vendor-specific gotchas', 'select-then-insert can create duplicates under concurrency'],
   'Should explain atomic upserts and the race condition of the naive approach.'),

  (2, 'LAG and LEAD', 'medium',
   'How do LAG and LEAD work? Show how you would compare each day with the previous day in a daily sales table and compute the change.',
   array['access a previous or next row without a self join', 'ORDER BY inside OVER defines the sequence', 'PARTITION BY restarts per group', 'an optional default value replaces NULL for the first row', 'change = current - LAG(current)', 'the first row has no previous value'],
   'Should show a correct LAG expression with ORDER BY and handle the first row.'),

  (2, 'Window Frames and Moving Averages', 'hard',
   'What is a window frame (ROWS BETWEEN ...)? How would you compute a 7-day moving average and a running total, and how do ROWS and RANGE differ?',
   array['the frame defines which rows around the current row are included', 'ROWS BETWEEN 6 PRECEDING AND CURRENT ROW for a 7-row moving average', 'SUM(x) OVER (ORDER BY date) gives a running total', 'ROWS counts physical rows', 'RANGE groups rows with equal ordering values (ties)', 'the first rows have smaller windows'],
   'Must show a correct frame clause and distinguish ROWS from RANGE.'),

  (2, 'Pivoting Data', 'medium',
   'How would you turn rows into columns (a pivot), for example monthly sales per product? Compare conditional aggregation with PIVOT syntax and mention unpivoting.',
   array['conditional aggregation: SUM(CASE WHEN month = x THEN amount END)', 'PIVOT exists in SQL Server and Oracle, crosstab in PostgreSQL', 'the output columns must be known in advance', 'dynamic SQL is needed for unknown columns', 'UNPIVOT or UNION ALL reverses it', 'conditional aggregation works in every database'],
   'Should show conditional aggregation and name its main limitation.'),

  (2, 'String Aggregation and JSON', 'medium',
   'How do you combine many rows into one text value per group with STRING_AGG or GROUP_CONCAT? How do modern databases store and query JSON data, and when should you avoid it?',
   array['STRING_AGG, GROUP_CONCAT or LISTAGG depending on the database', 'ORDER BY inside the aggregate controls the order', 'JSON column types and operators to extract fields', 'indexes on JSON data such as GIN in PostgreSQL', 'JSON suits flexible or semi-structured attributes', 'avoid JSON when you need constraints, joins and relational integrity'],
   'Should explain both features and give a sensible rule for using JSON.'),

  (2, 'NULLIF and COALESCE', 'medium',
   'Explain COALESCE and NULLIF. How would you use them to avoid division by zero and to show default values in reports?',
   array['COALESCE returns the first non-NULL argument', 'NULLIF returns NULL when two values are equal', 'x / NULLIF(y, 0) avoids division by zero', 'defaults for display', 'vendor functions such as ISNULL and IFNULL are not standard', 'types of the arguments must be compatible'],
   'Must show the NULLIF division pattern and explain COALESCE.'),

  (2, 'Dates and Time Zones in SQL', 'medium',
   'How do you handle dates, times and time zones in SQL? Discuss date truncation, intervals, timestamp with and without time zone, and grouping by month.',
   array['store timestamps in UTC', 'timestamp with time zone types', 'date truncation functions such as date_trunc for grouping by month', 'interval arithmetic', 'daylight saving changes make local days 23 or 25 hours', 'convert to local time only when displaying', 'function names differ between databases'],
   'Should recommend UTC storage and show grouping by month.'),

  (2, 'Temporary Tables, CTEs and Subqueries', 'medium',
   'Compare temporary tables, CTEs, subqueries and views. When would you choose each?',
   array['a CTE exists for one statement and improves readability', 'a temporary table lasts for the session and can be indexed', 'a subquery is inline and single-use', 'a view stores a query definition', 'materialization behavior differs by database', 'reuse of an intermediate result several times favors a temporary table'],
   'Should compare lifetime, reuse and performance characteristics.'),

  (2, 'Surrogate vs Natural Keys', 'medium',
   'Compare surrogate keys (generated ids) with natural keys (such as email or ISBN) and composite keys. What are the trade-offs?',
   array['natural keys carry meaning but can change', 'surrogate keys are stable and compact', 'composite keys suit junction tables', 'still enforce a unique constraint on the natural key', 'foreign keys referencing wide keys cost space and speed', 'integer ids versus UUIDs'],
   'Should give a balanced view and mention uniqueness constraints on natural keys.'),

  (2, 'Soft Deletes and Referential Actions', 'medium',
   'What is a soft delete and how does it differ from deleting rows? Explain ON DELETE CASCADE, SET NULL and RESTRICT, and the problems soft deletes can cause.',
   array['a deleted_at or is_deleted flag keeps the row', 'history is preserved but every query must filter', 'unique constraints can conflict with deleted rows, partial indexes help', 'CASCADE removes child rows, SET NULL clears the reference, RESTRICT blocks the delete', 'privacy rules may require real deletion', 'archive tables are an alternative'],
   'Should explain soft deletes with their drawbacks and the three referential actions.'),

  (2, 'Problem Solving: Above Department Average', 'medium',
   'How would you list employees who earn more than the average salary of their own department? Show a correlated subquery and a window function or join approach.',
   array['correlated subquery comparing with the average of the same department', 'join to a grouped average in a CTE', 'AVG(salary) OVER (PARTITION BY department)', 'filter in an outer query because window functions cannot appear in WHERE', 'NULL salaries are ignored by AVG', 'compare the performance of the approaches'],
   'Should give two correct approaches and note that window functions need an outer query.'),

  (2, 'Problem Solving: Finding Gaps', 'hard',
   'How would you find missing numbers in a sequence of ids, for example gaps in invoice numbers? Describe an approach with LAG or a self join.',
   array['compare each id with the previous one using LAG', 'a gap exists where the difference is greater than 1', 'generate_series or a recursive CTE can list the missing values', 'handle the first and last ids', 'performance on large tables', 'sequences can legitimately have gaps'],
   'Should detect gaps correctly and mention how to list the missing numbers.'),

  (2, 'Writing Efficient Queries', 'medium',
   'What habits make queries efficient? Discuss selecting only the columns you need, filtering early, avoiding functions on indexed columns, set-based operations and checking row counts.',
   array['avoid SELECT * and fetch only what you need', 'filter as early as possible', 'avoid functions on indexed columns in WHERE', 'prefer set-based SQL over row-by-row loops', 'paginate large results', 'check the plan with EXPLAIN'],
   'Should give several concrete habits with reasons.'),

  (2, 'Optimistic vs Pessimistic Locking', 'hard',
   'Compare optimistic locking (a version column) with pessimistic locking (SELECT ... FOR UPDATE). What is the lost update problem and when would you choose each?',
   array['pessimistic locking locks the rows until the transaction ends', 'optimistic locking checks a version at update time: WHERE id = ? AND version = ?', 'a lost update happens when two writers overwrite each other', 'retry or report a conflict when zero rows are updated', 'optimistic suits low contention', 'pessimistic suits high contention but risks waiting and deadlocks'],
   'Must explain both approaches and the lost update problem with a selection rule.'),

  (2, 'OLTP vs OLAP and Star Schema', 'medium',
   'Explain the difference between OLTP and OLAP systems. What are fact and dimension tables in a star schema, and why is the design used for analytics?',
   array['OLTP handles many small transactions on normalized data', 'OLAP handles large read-heavy aggregations', 'a fact table stores measurable events with foreign keys', 'dimension tables describe the context such as customer, product and date', 'denormalized dimensions make aggregation queries simple and fast', 'columnar storage and ETL support analytics'],
   'Should contrast the two workloads and describe the star schema correctly.'),

  -- ============ ROUND 3: ADVANCED / JOB ============
  (3, 'Gaps and Islands', 'hard',
   'What is the gaps-and-islands problem? Show how you would find consecutive date ranges during which a user was active, using ROW_NUMBER.',
   array['group consecutive values into islands', 'subtract the row number from the date to get a constant per island', 'GROUP BY that value', 'MIN and MAX give the start and end of each island', 'remove duplicate dates first', 'the same pattern works for ids and statuses'],
   'Should explain the row number trick and produce the start and end of each range.'),

  (3, 'Relational Division', 'hard',
   'How would you find customers who have bought every product in a category? Describe the relational division pattern.',
   array['compare the number of distinct products bought with the total in the category', 'GROUP BY customer HAVING COUNT(DISTINCT product) = (subquery)', 'alternative: double NOT EXISTS', 'filter to the category in both places', 'duplicates in purchases must not inflate the count', 'consider performance on large tables'],
   'Should give a correct counting approach or the double NOT EXISTS form.'),

  (3, 'Table Partitioning', 'hard',
   'What is table partitioning? Compare range, list and hash partitioning, explain partition pruning, and name the pitfalls.',
   array['a large table is split into smaller physical parts', 'range partitioning often by date', 'list partitioning by category and hash for even distribution', 'pruning needs queries that filter on the partition key', 'dropping an old partition is fast compared with a huge DELETE', 'unique constraints must include the partition key', 'too many partitions add overhead'],
   'Should explain the types, pruning and at least two pitfalls or benefits.'),

  (3, 'Replication Lag', 'hard',
   'A user updates their profile but the page still shows the old data because reads come from a replica. Why does this happen and how do you handle it?',
   array['asynchronous replication causes lag', 'eventual consistency on replicas', 'read-your-writes: send reads after a write to the primary for a short time', 'sticky routing or tracking the write position', 'synchronous replication costs write latency', 'monitor lag and design the UI to tolerate it'],
   'Should explain lag and give at least two practical mitigations.'),

  (3, 'Plan Regressions and Statistics', 'hard',
   'A query that was fast yesterday is suddenly slow, with no code change. What could have changed in the database and how do you investigate?',
   array['stale or missing statistics, so run ANALYZE', 'data growth or a changed data distribution', 'a different plan chosen, for example parameter sniffing or a generic plan', 'a missing or bloated index', 'locks or blocked queries', 'compare the good and bad plans', 'fix with statistics, indexes or query changes before hints'],
   'Should list several realistic causes and a systematic investigation.'),

  (3, 'Materialized Views and Summary Tables', 'hard',
   'When would you use a materialized view or a summary table? Discuss refresh strategies, staleness and incremental updates.',
   array['precompute expensive aggregations', 'full versus incremental or concurrent refresh', 'staleness must be acceptable to users', 'summary tables maintained by jobs or triggers', 'indexes on materialized views', 'trade-off: faster reads against extra write and storage cost'],
   'Should explain the trade-off between freshness and speed with a refresh strategy.'),

  (3, 'Multi-tenancy and Row-Level Security', 'hard',
   'How would you design a database for many customers (tenants) so that no tenant can ever see the data of another? Compare shared tables with a tenant id, separate schemas and separate databases, and explain row-level security.',
   array['tenant_id column on every table in the shared model', 'row-level security policies enforce the filter in the database', 'separate schemas or databases give stronger isolation at higher cost', 'noisy neighbors and per-tenant backups', 'composite indexes that start with tenant_id', 'never rely only on application filters'],
   'Should compare the isolation models and explain row-level security as a safety net.'),

  (3, 'Full-Text Search', 'hard',
   'How is full-text search different from LIKE? Explain tokenization, stemming, ranking and the indexes involved, and when to move to a dedicated search engine.',
   array['full-text search indexes words, not raw text', 'stemming and stop words', 'relevance ranking', 'GIN or FULLTEXT indexes', 'a leading wildcard LIKE cannot use a normal index', 'trigram indexes support fuzzy matching', 'dedicated engines such as Elasticsearch for large or advanced needs'],
   'Should explain why full-text is faster and smarter than LIKE and name the index types.'),

  (3, 'Idempotent Data Pipelines', 'hard',
   'How do you design a data load (ETL) so that re-running it after a failure does not create duplicates or lose data? Discuss staging tables, upserts, deduplication and late-arriving data.',
   array['idempotent steps give the same result when repeated', 'load into a staging table, then merge into the target', 'unique business keys and upserts', 'delete-and-reload by partition or batch', 'watermarks for incremental loads', 'handle late-arriving records', 'validate row counts and use transactions'],
   'Should describe a repeatable load design with staging and upserts.'),

  (3, 'Audit Trails and Change Data Capture', 'hard',
   'How can you track who changed what in a database? Compare audit tables with triggers, application-level logging, temporal tables and change data capture.',
   array['audit table stores old and new values, user and time', 'triggers capture changes even from other tools', 'application logging misses direct database changes', 'temporal or system-versioned tables keep history', 'change data capture reads the transaction log', 'storage, performance and privacy costs'],
   'Should compare at least three approaches with their trade-offs.'),

  (3, 'Large Updates and Deletes', 'hard',
   'You must delete or update 50 million rows in a live table. What can go wrong and how would you do it safely?',
   array['one huge transaction holds locks and grows the log', 'work in batches with commits between them', 'use an index for the batch condition', 'run during low traffic and watch replication lag', 'dropping an old partition is faster than deleting rows', 'table bloat and vacuum considerations', 'verify counts and have a rollback plan'],
   'Should describe batching and the main operational risks.'),

  (3, 'SQL vs NoSQL Trade-offs', 'hard',
   'For a new product, how do you decide between a relational database and a NoSQL store? Discuss query needs, consistency, scaling, schema flexibility and the CAP theorem at a practical level.',
   array['access patterns drive the choice', 'relational for joins, constraints and transactions', 'document stores for flexible aggregates read as a whole', 'CAP: during a partition choose consistency or availability', 'scale reads and writes differently', 'operational experience of the team', 'start simple and avoid premature complexity'],
   'Should give a reasoned decision process and not a slogan.'),

  (3, 'Debugging: LEFT JOIN with WHERE', 'hard',
   'A LEFT JOIN query suddenly loses customers who have no orders after you add a filter on a column of the orders table in the WHERE clause. Why does this happen and how do you fix it?',
   array['unmatched rows have NULL in the right table columns', 'a WHERE condition on those columns removes the NULL rows', 'the query behaves like an INNER JOIN', 'move the condition into the ON clause', 'or allow NULL explicitly in the WHERE', 'verify with row counts'],
   'Must explain the effect of WHERE versus ON on an outer join and give the fix.'),

  (3, 'Debugging: Averages and Integer Division', 'hard',
   'A report shows a percentage of 0 or a wrong average. Explain integer division, the average-of-averages mistake, and how to calculate weighted averages correctly.',
   array['integer divided by integer truncates in many databases', 'cast to a decimal type or multiply by 1.0', 'an average of group averages is wrong when groups differ in size', 'use SUM divided by COUNT over the underlying rows', 'AVG ignores NULL values', 'round only at the end'],
   'Should explain both bugs with correct fixes.'),

  (3, 'Behavioural: A Slow Query', 'hard',
   'Tell me about a time you found and fixed a slow query or a data problem. How did you diagnose it, what did you change and how did you verify the improvement?',
   array['a specific, honest example', 'a measured baseline before changing anything', 'tools such as EXPLAIN or monitoring', 'the root cause', 'the fix and its trade-offs', 'before and after results', 'what you learned'],
   'This is a behavioural and technical question. Reward specific, honest detail with measurements. A vague answer without a concrete problem should score low.')
) as v(round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'sql';