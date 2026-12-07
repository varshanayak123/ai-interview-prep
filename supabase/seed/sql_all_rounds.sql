insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, v.round, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  -- ============ ROUND 1: FUNDAMENTALS ============
  (1, 'SQL and Databases', 'easy',
   'What is SQL and how does a relational database organize data? Explain tables, rows and columns, and the difference between DDL, DML, DQL and DCL.',
   array['SQL is a language for defining and querying relational data', 'tables hold rows and columns', 'DDL defines structure: CREATE, ALTER, DROP', 'DML changes data: INSERT, UPDATE, DELETE', 'DQL queries data with SELECT', 'DCL controls access: GRANT and REVOKE'],
   'Should explain the relational model and place the main statements in the right category.'),

  (1, 'NULL Values', 'easy',
   'What does NULL mean in SQL? How does it behave in comparisons, and how do you test for it?',
   array['NULL means unknown or missing, not zero or an empty string', 'comparing with = or <> gives unknown, not true', 'use IS NULL and IS NOT NULL', 'three-valued logic: true, false, unknown', 'COALESCE replaces NULL with a default', 'aggregate functions ignore NULL values'],
   'Must explain that NULL is not equal to anything, even another NULL, and give the correct test.'),

  (1, 'Keys', 'easy',
   'What are a primary key and a foreign key? Why do relational databases use them?',
   array['primary key uniquely identifies each row and cannot be NULL', 'only one primary key per table, which can be composite', 'foreign key references a key in another table', 'referential integrity prevents orphan rows', 'ON DELETE options such as CASCADE and RESTRICT'],
   'Should explain both keys and referential integrity. Bonus for composite keys or ON DELETE behavior.'),

  (1, 'SELECT Basics', 'easy',
   'Describe the structure of a basic SELECT query. In what order do the clauses appear, and what do DISTINCT and column aliases do?',
   array['SELECT columns FROM table WHERE condition ORDER BY', 'WHERE filters rows', 'ORDER BY sorts results, ascending by default', 'DISTINCT removes duplicate rows from the result', 'aliases rename columns or tables with AS', 'LIMIT restricts the number of rows'],
   'Should give the correct clause order and explain DISTINCT and aliases.'),

  (1, 'Filtering', 'easy',
   'Explain the operators AND, OR, NOT, IN, BETWEEN and LIKE. What is a common mistake when mixing AND with OR?',
   array['AND binds tighter than OR', 'use parentheses to make the intent clear', 'IN matches any value in a list', 'BETWEEN is inclusive at both ends', 'LIKE uses wildcards % and _', 'NOT negates a condition'],
   'Should explain each operator and the precedence pitfall with AND and OR.'),

  (1, 'Aggregate Functions', 'easy',
   'Name the common aggregate functions. What is the difference between COUNT(*), COUNT(column) and COUNT(DISTINCT column)?',
   array['COUNT, SUM, AVG, MIN, MAX', 'COUNT(*) counts all rows', 'COUNT(column) skips NULL values', 'COUNT(DISTINCT column) counts unique non-NULL values', 'aggregates collapse many rows into one value', 'AVG ignores NULL values'],
   'Must distinguish the three COUNT forms and mention NULL handling.'),

  (1, 'GROUP BY and HAVING', 'medium',
   'How does GROUP BY work? What is the difference between WHERE and HAVING, and what rule applies to the columns in the SELECT list?',
   array['GROUP BY forms groups and aggregates each one', 'WHERE filters rows before grouping', 'HAVING filters groups after aggregation', 'non-aggregated selected columns must appear in GROUP BY', 'example: total sales per customer with HAVING on the total'],
   'Should explain the order of filtering and the column rule with a small example.'),

  (1, 'Joins', 'medium',
   'Explain INNER JOIN, LEFT JOIN, RIGHT JOIN, FULL JOIN and CROSS JOIN. When would you use each?',
   array['INNER JOIN returns only matching rows', 'LEFT JOIN keeps all rows from the left table', 'RIGHT JOIN keeps all rows from the right table', 'FULL JOIN keeps all rows from both', 'CROSS JOIN gives every combination', 'unmatched columns appear as NULL', 'ON defines the join condition'],
   'Should explain all five and how unmatched rows appear. Strong answers give a realistic use for each.'),

  (1, 'UNION', 'medium',
   'What is the difference between UNION and UNION ALL? What rules must the combined queries follow?',
   array['UNION combines results and removes duplicates', 'UNION ALL keeps duplicates and is faster', 'same number of columns in both queries', 'compatible data types in matching positions', 'column names come from the first query', 'INTERSECT and EXCEPT are related set operations'],
   'Must explain duplicate handling, the performance difference and the column rules.'),

  (1, 'Changing Data', 'easy',
   'How do you insert, update and delete rows? Why is the WHERE clause so important in UPDATE and DELETE, and how can you protect yourself?',
   array['INSERT INTO table (columns) VALUES (...)', 'UPDATE table SET column = value WHERE condition', 'DELETE FROM table WHERE condition', 'without WHERE every row is affected', 'run a SELECT with the same WHERE first', 'use a transaction so you can roll back'],
   'Should show all three statements and a sensible safety habit.'),

  (1, 'DELETE, TRUNCATE and DROP', 'medium',
   'Compare DELETE, TRUNCATE and DROP. What do they remove, and can they be rolled back?',
   array['DELETE removes rows, can use WHERE and fires triggers', 'TRUNCATE removes all rows quickly and keeps the table structure', 'DROP removes the whole table and its structure', 'DELETE is logged row by row', 'rollback support varies by database and transaction use', 'TRUNCATE often resets auto-increment counters'],
   'Should distinguish the three and mention WHERE support and rollback differences.'),

  (1, 'Constraints', 'easy',
   'What constraints can you define on a table? Give an example of how each protects data quality.',
   array['NOT NULL', 'UNIQUE', 'PRIMARY KEY', 'FOREIGN KEY', 'CHECK', 'DEFAULT', 'constraints enforce rules inside the database'],
   'Should name several constraints and explain what each one prevents.'),

  (1, 'CASE Expressions', 'medium',
   'What is a CASE expression in SQL? Show how you would label students as Pass or Fail based on a score column.',
   array['CASE WHEN condition THEN value ELSE value END', 'evaluated top to bottom, first match wins', 'ELSE is optional and defaults to NULL', 'can be used in SELECT, ORDER BY and aggregates', 'example: CASE WHEN score >= 40 THEN Pass ELSE Fail END'],
   'Should show correct CASE syntax and explain top-to-bottom evaluation.'),

  (1, 'Functions', 'easy',
   'Name common string, numeric and date functions in SQL. Why can the exact function names differ between databases?',
   array['string functions such as UPPER, LOWER, LENGTH, SUBSTRING, TRIM, CONCAT', 'numeric functions such as ROUND, ABS, CEIL, FLOOR', 'date functions such as CURRENT_DATE and date arithmetic', 'each database has its own dialect and extensions', 'standard SQL covers the core only', 'check the documentation for your database'],
   'Should name examples in each group and acknowledge dialect differences.'),

  (1, 'Limiting and Pagination', 'medium',
   'How do you return only the first 10 rows of a query, or page 3 of the results? Why does ORDER BY matter, and what are the performance concerns with large offsets?',
   array['LIMIT and OFFSET in PostgreSQL and MySQL', 'TOP in SQL Server and FETCH FIRST in standard SQL', 'without ORDER BY the row order is not guaranteed', 'large offsets still scan skipped rows', 'keyset pagination uses a WHERE on the last seen key', 'order by a unique column for stable paging'],
   'Should show a correct paging approach and explain why ORDER BY is required. Bonus for keyset pagination.'),

  -- ============ ROUND 2: INTERMEDIATE ============
  (2, 'Finding Missing Rows', 'medium',
   'Given tables customers and orders, how would you find customers who have never placed an order? Show at least two approaches.',
   array['LEFT JOIN orders and filter where the order key IS NULL', 'NOT EXISTS with a correlated subquery', 'NOT IN works but is risky when the list contains NULL', 'the join condition must use the foreign key', 'compare readability and performance'],
   'Should give two correct approaches and recognise the NOT IN with NULL risk.'),

  (2, 'Subqueries', 'medium',
   'What is a subquery? Explain scalar, row and table subqueries, and what makes a subquery correlated.',
   array['a query nested inside another query', 'scalar subquery returns a single value', 'table subquery can be used in FROM or with IN', 'correlated subquery references the outer query', 'a correlated subquery may run once per outer row', 'often rewritable as a join'],
   'Should explain the kinds and the correlated case with a performance remark.'),

  (2, 'IN vs EXISTS', 'hard',
   'Compare IN and EXISTS. When do they behave differently, especially with NULL values, and which is usually better for large tables?',
   array['IN compares a value with a list or subquery result', 'EXISTS checks whether any row is returned', 'EXISTS stops at the first match', 'NOT IN returns no rows if the list contains NULL', 'NOT EXISTS handles NULL safely', 'modern optimizers often treat them similarly, so check the plan'],
   'Must explain the NOT IN with NULL trap and the early-exit idea of EXISTS.'),

  (2, 'Normalization', 'medium',
   'What is database normalization? Explain 1NF, 2NF and 3NF, the anomalies they prevent, and when you might denormalize.',
   array['1NF: atomic values, no repeating groups', '2NF: no partial dependency on part of a composite key', '3NF: no transitive dependency on non-key columns', 'prevents update, insert and delete anomalies', 'reduces redundancy', 'denormalize for read performance with a conscious trade-off'],
   'Should explain the three forms and the anomalies, and give a fair reason to denormalize.'),

  (2, 'Indexes', 'medium',
   'What is an index and how does it speed up queries? What are the costs, and when would an index not help?',
   array['index is a separate data structure, often a B-tree', 'avoids scanning the whole table', 'speeds up reads, WHERE, JOIN and ORDER BY', 'slows writes and uses storage', 'low-selectivity columns benefit little', 'composite index column order matters', 'small tables may not need indexes'],
   'Should explain the benefit and the costs and name a case where an index does not help.'),

  (2, 'Window Functions', 'hard',
   'What are window functions? Explain ROW_NUMBER, RANK and DENSE_RANK, PARTITION BY, and how a window function differs from GROUP BY.',
   array['perform calculations across related rows without collapsing them', 'OVER clause with PARTITION BY and ORDER BY', 'ROW_NUMBER gives unique sequence numbers', 'RANK leaves gaps after ties', 'DENSE_RANK has no gaps', 'GROUP BY reduces rows, window functions keep every row', 'running totals with SUM OVER'],
   'Must explain the three ranking functions with tie behavior and the difference from GROUP BY.'),

  (2, 'Common Table Expressions', 'medium',
   'What is a CTE (WITH clause)? How is it different from a subquery or a temporary table, and when would you use a recursive CTE?',
   array['named temporary result set for one statement', 'improves readability and reuse within a query', 'not stored beyond the statement', 'temporary tables persist for the session', 'recursive CTE for hierarchies such as org charts', 'optimizer behavior varies by database'],
   'Should explain the purpose and contrast with subqueries and temporary tables.'),

  (2, 'Transactions and ACID', 'medium',
   'What is a transaction? Explain the ACID properties with a bank transfer example, and the roles of COMMIT and ROLLBACK.',
   array['a group of statements that succeed or fail together', 'atomicity: all or nothing', 'consistency: constraints remain valid', 'isolation: concurrent transactions do not interfere improperly', 'durability: committed data survives a crash', 'BEGIN, COMMIT and ROLLBACK', 'transfer: debit and credit in one transaction'],
   'Should explain all four properties and tie them to a realistic example.'),

  (2, 'Views', 'medium',
   'What is a view? What are the benefits and limitations, and how does a materialized view differ?',
   array['a stored query that behaves like a virtual table', 'simplifies complex queries and hides columns', 'can restrict access for security', 'regular view runs the query each time', 'materialized view stores results and needs refreshing', 'updating through views has restrictions'],
   'Should explain the benefits and contrast views with materialized views.'),

  (2, 'Self Joins', 'medium',
   'What is a self join? Show how you would list each employee together with the name of their manager from a single employees table.',
   array['joining a table to itself using two aliases', 'employees table has a manager_id referencing employee id', 'use LEFT JOIN to keep employees without a manager', 'aliases such as e and m', 'also useful for comparing rows in the same table'],
   'Should explain the aliases and give a correct join with a LEFT JOIN for top-level managers.'),

  (2, 'Problem Solving: Second Highest Salary', 'medium',
   'How would you find the second highest salary in an employees table? Describe at least two approaches and how ties and missing results are handled.',
   array['subquery with MAX of salaries below the maximum', 'ORDER BY DESC with LIMIT 1 OFFSET 1 on distinct salaries', 'DENSE_RANK window function and filter rank = 2', 'DISTINCT handles ties at the top', 'return NULL when there is no second value', 'generalise to the Nth highest'],
   'Should give two correct approaches and deal with duplicate salaries.'),

  (2, 'Problem Solving: Duplicates', 'medium',
   'How would you find duplicate email addresses in a users table, and how would you delete the extra rows while keeping one of each?',
   array['GROUP BY email HAVING COUNT(*) > 1 finds duplicates', 'ROW_NUMBER over PARTITION BY email in a CTE', 'delete rows where the row number is greater than 1', 'keep the oldest or newest by an ordering column', 'add a UNIQUE constraint afterwards to prevent repeats', 'back up or test with SELECT first'],
   'Should find duplicates correctly and give a safe deletion approach plus prevention.'),

  (2, 'Conditional Aggregation', 'hard',
   'You have an orders table with a status column. How would you produce one row per customer with separate columns counting pending, shipped and cancelled orders?',
   array['aggregate with CASE inside the function', 'SUM(CASE WHEN status = pending THEN 1 ELSE 0 END)', 'COUNT with CASE returning NULL for other rows', 'GROUP BY customer', 'works in every database, unlike specific PIVOT syntax', 'handle customers with no orders using a LEFT JOIN'],
   'Should show conditional aggregation correctly and group by customer.'),

  -- ============ ROUND 3: ADVANCED / JOB ============
  (3, 'Reading Execution Plans', 'hard',
   'A query is slow. How would you use EXPLAIN or EXPLAIN ANALYZE to find out why, and what do you look for in the plan?',
   array['EXPLAIN shows the planned steps, ANALYZE shows actual timing', 'sequential scan versus index scan', 'join methods such as nested loop, hash join and merge join', 'estimated versus actual row counts reveal bad statistics', 'expensive sorts and temporary files', 'update statistics or add a suitable index', 'test again after the change'],
   'Should describe using the plan and name concrete things to look for, not just say add an index.'),

  (3, 'Index Design', 'hard',
   'A query filters on customer_id and status and sorts by created_at. How would you design an index for it, and what factors decide the column order?',
   array['composite index on the filter columns, then the sort column', 'equality columns first, then range or sort columns', 'selectivity of each column', 'covering index with included columns avoids table lookups', 'the leftmost prefix rule', 'balance against write cost and number of indexes'],
   'Should propose a sensible composite index and explain column order and trade-offs.'),

  (3, 'Sargable Queries', 'hard',
   'What does it mean for a query condition to be sargable? Give examples of conditions that stop an index from being used and how to rewrite them.',
   array['search ARGument ABLE: the condition can use an index seek', 'functions on the indexed column prevent index use', 'example: YEAR(order_date) = 2024 becomes a date range', 'leading wildcard LIKE with % at the start', 'implicit type conversions', 'move the calculation to the other side of the comparison'],
   'Should explain the idea and give at least two bad patterns with their rewrites.'),

  (3, 'Isolation Levels', 'hard',
   'Explain the transaction isolation levels and the anomalies they prevent: dirty read, non-repeatable read and phantom read. What is MVCC?',
   array['READ UNCOMMITTED, READ COMMITTED, REPEATABLE READ, SERIALIZABLE', 'dirty read: reading uncommitted data', 'non-repeatable read: the same row changes between reads', 'phantom read: new rows appear in a repeated query', 'higher isolation means fewer anomalies but more locking or conflicts', 'MVCC keeps row versions so readers do not block writers', 'defaults differ by database'],
   'Should match each level to the anomalies it prevents and explain the trade-off.'),

  (3, 'Deadlocks and Locking', 'hard',
   'What is a deadlock in a database? How does it happen, how do databases handle it, and how do you reduce the chance of deadlocks?',
   array['two transactions wait for locks held by each other', 'the database detects it and aborts one transaction', 'access rows and tables in a consistent order', 'keep transactions short', 'retry the aborted transaction', 'SELECT FOR UPDATE and lock scope', 'proper indexes reduce lock ranges'],
   'Should give a concrete scenario and several prevention techniques including retry logic.'),

  (3, 'The N+1 Query Problem', 'hard',
   'What is the N+1 query problem, especially when using an ORM? How do you detect it and fix it?',
   array['one query for a list, then one extra query per item', 'common with lazy loading in ORMs', 'detect with query logs or a profiler', 'fix with joins or eager loading', 'batch with WHERE id IN (...)', 'measure the query count before and after'],
   'Should describe the pattern clearly and give at least two fixes and a detection method.'),

  (3, 'Schema Design', 'hard',
   'Design a database schema for an online store with customers, products, orders and order items. Explain your tables, keys, relationships and important constraints.',
   array['customers, products, orders and order_items tables', 'one-to-many customer to orders, many-to-many orders to products through order_items', 'primary keys and foreign keys', 'store the price at purchase time in order_items', 'constraints: NOT NULL, UNIQUE email, CHECK quantity > 0', 'indexes on foreign keys and common filters', 'use DECIMAL for money'],
   'Should produce a sensible normalized design with the junction table and the price snapshot idea.'),

  (3, 'SQL Injection', 'hard',
   'What is SQL injection, and how do you prevent it in an application?',
   array['untrusted input becomes part of the SQL text', 'attacker can read, change or delete data', 'use parameterized queries or prepared statements', 'ORMs help but raw queries can still be vulnerable', 'least privilege database accounts', 'input validation as an extra layer', 'escaping alone is not a reliable defense'],
   'Must name parameterized queries as the main defense and explain why string concatenation is dangerous.'),

  (3, 'Scaling a Database', 'hard',
   'Your database is becoming slow as data and traffic grow. Describe the options for scaling it and the trade-offs of each: indexing, caching, read replicas, partitioning and sharding.',
   array['optimize queries and indexes first', 'cache frequent reads outside the database', 'read replicas scale reads but have replication lag', 'partitioning splits a large table into smaller parts', 'sharding spreads data across servers and adds complexity', 'vertical scaling versus horizontal scaling', 'measure before choosing'],
   'Should order the options sensibly, starting with measurement and optimization, and explain the trade-offs.'),

  (3, 'Problem Solving: Top N per Group', 'hard',
   'How would you list the top 3 highest-paid employees in each department? Explain how ties are handled.',
   array['DENSE_RANK or RANK over PARTITION BY department ORDER BY salary DESC', 'wrap in a CTE or subquery and filter rank <= 3', 'ROW_NUMBER gives exactly 3 rows but breaks ties arbitrarily', 'DENSE_RANK keeps all tied employees', 'correlated subquery alternative', 'state the tie decision clearly'],
   'Should use a ranking window function with PARTITION BY and explain the tie behavior.'),

  (3, 'Problem Solving: Month over Month', 'hard',
   'Given a table of daily sales, how would you calculate total sales per month and the growth compared with the previous month?',
   array['group by month using a date truncation function', 'LAG window function to get the previous month total', 'growth = (current - previous) / previous', 'handle the first month where there is no previous value', 'guard against division by zero', 'a CTE keeps the query readable'],
   'Should aggregate by month and use LAG correctly, with care for the first month and division by zero.'),

  (3, 'Recursive Queries', 'hard',
   'How would you list an entire reporting chain, from a given employee up to the CEO, using a recursive CTE? Explain the anchor and recursive parts and how to avoid infinite loops.',
   array['anchor query selects the starting employee', 'recursive part joins the employees table to the previous result', 'UNION ALL combines the parts', 'stops when no new rows are found', 'a depth counter or visited path guards against cycles', 'some databases need the RECURSIVE keyword'],
   'Should describe both parts correctly and a cycle guard.'),

  (3, 'Safe Schema Changes', 'hard',
   'How would you add a new column or a new index to a very large production table without causing downtime?',
   array['large tables can be locked by schema changes', 'add the column as nullable or with a cheap default first', 'build indexes concurrently where supported', 'backfill data in small batches', 'deploy changes in backward-compatible steps', 'test on a copy and have a rollback plan', 'run during low traffic and monitor locks'],
   'Should show awareness of locking and a staged, reversible approach.'),

  (3, 'Debugging Wrong Totals', 'hard',
   'A report shows revenue that is much higher than the real total after you joined orders to order items and to shipments. What probably went wrong, and how do you fix and verify it?',
   array['join fan-out multiplies rows when joining one-to-many tables', 'aggregating after multiple joins double counts', 'aggregate each table separately in subqueries or CTEs before joining', 'COUNT DISTINCT can hide the problem but is not a real fix', 'verify with row counts and a known total', 'check the join keys and cardinality'],
   'Must identify row multiplication from joins and give a correct fix plus a verification step.'),

  (3, 'Project Discussion', 'hard',
   'Tell me about a project where you designed or worked with a database. What was the hardest data or query problem, how did you solve it, and what would you improve?',
   array['clear description of the project and your role', 'a specific data or performance challenge', 'reasoning behind the solution', 'tools or database used and why', 'result or outcome', 'honest reflection and lessons learned'],
   'This is a behavioural and technical question. Reward specific, honest detail. A vague answer without a concrete problem should score low.')
) as v(round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'sql';