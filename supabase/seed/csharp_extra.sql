insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, v.round, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  -- ============ ROUND 1: FUNDAMENTALS ============
  (1, 'Namespaces and using Directives', 'easy',
   'What are namespaces in C#, and what do using directives do? Explain global usings, using aliases, and how file-scoped namespaces differ from block-scoped ones.',
   array['namespaces organize types and avoid name clashes', 'a using directive imports a namespace so you can use short names', 'global using applies to the whole project', 'using alias resolves conflicts, for example using Json = System.Text.Json', 'file-scoped namespace uses a single line ending in a semicolon', 'the using statement for disposal is a different feature', 'fully qualified names resolve conflicts'],
   'Should explain namespaces and the main using forms and distinguish the using directive from the using statement.'),

  (1, 'Operators and Overflow', 'medium',
   'Explain the arithmetic, logical, bitwise and conditional operators in C#. What happens on integer overflow, and what do checked and unchecked do?',
   array['arithmetic, comparison, logical and bitwise operators', '&& and || short-circuit', 'ternary operator condition ? a : b', 'integer division truncates', 'by default integer overflow wraps silently in an unchecked context', 'checked throws OverflowException', 'checked contexts can be enabled project-wide'],
   'Must explain overflow behavior and the checked keyword.'),

  (1, 'Console Input and Formatting', 'easy',
   'How do you read user input in a console application and convert it safely? Explain Console.ReadLine, int.TryParse, and string formatting with interpolation and format specifiers such as :C and :N2.',
   array['Console.ReadLine returns a string or null', 'int.TryParse avoids exceptions on bad input', 'validate in a loop', 'interpolation with $ and expressions in braces', 'format specifiers such as :C for currency, :N2 for two decimals and :D for padding', 'culture affects the output format', 'Console.WriteLine versus Console.Write'],
   'Should show safe parsing with TryParse and common format specifiers.'),

  (1, 'Dates and Times', 'medium',
   'How do DateTime, DateOnly, TimeOnly, TimeSpan and DateTimeOffset differ? Explain common mistakes with time zones and why UTC is recommended for storage.',
   array['DateTime has a Kind: Local, Utc or Unspecified', 'DateTimeOffset includes the offset from UTC', 'DateOnly and TimeOnly model dates and times separately', 'TimeSpan is a duration', 'DateTime.UtcNow versus DateTime.Now', 'store UTC and convert for display', 'daylight saving time causes errors with local times'],
   'Should distinguish the types and recommend UTC storage with the reasons.'),

  (1, 'Arrays, Indexes and Ranges', 'medium',
   'Beyond basic arrays, how do the index-from-end operator (^) and the range operator (..) work? Show how to take the last element, the first three elements and a slice of an array, and explain Array.Sort and similar helpers.',
   array['arr[^1] is the last element', 'arr[..3] takes the first three, arr[2..5] takes a range', 'ranges on arrays create copies', 'Span and ReadOnlySpan slice without copying', 'Array.Sort, Array.Reverse, Array.IndexOf and Array.Resize', 'jagged arrays versus rectangular arrays', 'IndexOutOfRangeException on invalid access'],
   'Should demonstrate ^ and .. correctly and mention the helper methods.'),

  (1, 'Tuples and Deconstruction', 'medium',
   'What are tuples in C#? Explain tuple syntax, named elements, returning several values from a method, deconstruction, and when a record or class is better.',
   array['value tuples such as (int Id, string Name)', 'named elements improve readability', 'a method can return a tuple instead of using out parameters', 'deconstruction: var (id, name) = GetUser()', 'discards with underscore', 'tuples are mutable value types', 'use a record or class for data that is widely shared'],
   'Should show tuple returns and deconstruction and a fair limit on using them.'),

  (1, 'Local Functions and Expression-bodied Members', 'easy',
   'What are local functions and expression-bodied members in C#? Show examples and explain when they improve code and when they hurt readability.',
   array['a local function is declared inside another method', 'it can use variables of the enclosing method', 'useful for helpers and recursion', 'expression-bodied members use the => syntax', 'good for short, simple members', 'long expressions reduce readability', 'static local functions avoid accidental captures'],
   'Should explain both features with a balanced view.'),

  (1, 'Dictionary Operations', 'medium',
   'How do you use Dictionary<TKey, TValue> correctly? Explain Add versus the indexer, TryGetValue, ContainsKey, removing items, iterating over KeyValuePair, and what happens with duplicate or missing keys.',
   array['Add throws on a duplicate key', 'the indexer sets or overwrites a value', 'reading a missing key throws KeyNotFoundException', 'TryGetValue checks and reads in one lookup', 'TryAdd and GetValueOrDefault', 'iterate with foreach over KeyValuePair', 'keys need correct Equals and GetHashCode'],
   'Should explain safe access patterns and the exceptions for duplicates and missing keys.'),

  (1, 'Math and Random', 'easy',
   'What does the Math class provide? Compare Random, Random.Shared and RandomNumberGenerator, and say which you would use to generate a password reset token.',
   array['Math.Abs, Pow, Sqrt, Round, Floor, Ceiling, Min and Max', 'Math.Round uses banker rounding by default', 'Random is a pseudo-random generator', 'Random.Shared is thread-safe', 'RandomNumberGenerator is cryptographically secure', 'use RandomNumberGenerator for tokens and passwords', 'seeding produces repeatable sequences'],
   'Must recommend a cryptographically secure generator for tokens and know the rounding default.'),

  (1, 'The Object Base Class', 'medium',
   'Every type in C# derives from System.Object. Which members does it provide? Explain ToString, Equals, GetHashCode, GetType and typeof, and why overriding ToString is useful.',
   array['ToString, Equals, GetHashCode and GetType', 'default ToString shows the type name', 'override ToString for readable logs and debugging', 'GetType returns the runtime type and typeof the compile-time type', 'value types derive from System.ValueType', 'Equals and GetHashCode are overridden together'],
   'Should name the members and explain GetType versus typeof.'),

  (1, 'Interface Basics', 'easy',
   'What is an interface in C#? Show how to declare and implement one, how a class can implement several interfaces, and how interfaces help with testing and flexibility.',
   array['an interface defines members without implementation', 'a class implements it and must provide all members', 'a class can implement many interfaces', 'program to the interface, not the concrete class', 'enables substitution and mocking in tests', 'explicit interface implementation resolves name clashes', 'interface names usually start with I'],
   'Should explain declaring and implementing interfaces and the benefit for testing.'),

  (1, 'File I/O', 'medium',
   'How do you read and write files in C#? Compare File.ReadAllText, File.ReadLines, StreamReader and StreamWriter, and explain using, Path helpers and error handling.',
   array['File.ReadAllText and WriteAllText for small files', 'File.ReadLines streams lines lazily for large files', 'StreamReader and StreamWriter with using for disposal', 'Path.Combine instead of string concatenation', 'handle FileNotFoundException and IOException', 'async versions such as ReadAllTextAsync', 'specify the encoding when it matters'],
   'Should show both simple and streaming approaches with proper disposal.'),

  (1, 'The dotnet CLI and NuGet', 'easy',
   'How do you create, build and run a C# project from the command line? Explain dotnet new, build, run and test, project files (.csproj) and NuGet packages.',
   array['dotnet new creates a project from a template', 'dotnet build compiles and dotnet run builds and runs', 'dotnet test runs unit tests', 'the .csproj file defines the target framework and dependencies', 'dotnet add package installs a NuGet package', 'a solution file groups projects', 'restore downloads dependencies'],
   'Should name the main commands and explain the role of the project file and NuGet.'),

  (1, 'Naming Conventions and XML Documentation', 'easy',
   'What are the standard C# naming conventions for classes, methods, properties, fields, parameters and interfaces? What are XML documentation comments?',
   array['PascalCase for types, methods and properties', 'camelCase for parameters and locals', 'underscore prefix is common for private fields', 'interfaces start with I', 'async methods end with Async', 'XML comments with three slashes document members', 'tags such as summary, param and returns appear in IntelliSense'],
   'Should list the conventions correctly and explain XML documentation.'),

  (1, 'Modifying Collections While Iterating', 'medium',
   'What happens if you add or remove items from a List inside a foreach loop over the same list? Explain the exception and show safe alternatives.',
   array['InvalidOperationException: collection was modified', 'the enumerator detects a version change', 'iterate over a copy using ToList', 'iterate backwards with a for loop when removing', 'RemoveAll with a predicate', 'build a new filtered list instead', 'concurrent collections for multithreaded cases'],
   'Must name the exception and give at least two safe alternatives.'),

  -- ============ ROUND 2: INTERMEDIATE ============
  (2, 'Composition over Inheritance', 'medium',
   'When would you prefer composition over inheritance in C#? Give an example of a design that starts with inheritance and becomes cleaner with composition and interfaces.',
   array['inheritance models is-a, composition models has-a', 'deep hierarchies are fragile', 'composition allows swapping behavior at run time', 'strategy pattern through injected interfaces', 'avoid inheriting only to reuse code', 'sealed classes prevent accidental inheritance', 'Liskov substitution as a test of valid inheritance'],
   'Should give a reasoned preference with a concrete example.'),

  (2, 'Operator Overloading and Conversions', 'hard',
   'How do you overload operators such as + and == in C#? Explain implicit and explicit conversion operators and the rules that make overloading safe and predictable.',
   array['public static operator methods in the type', 'overload == together with !=, Equals and GetHashCode', 'implicit conversions must not lose data or throw', 'explicit conversions require a cast and may lose data', 'keep the natural meaning of the operator', 'records and structs often need value semantics', 'not all operators can be overloaded'],
   'Should show operator syntax and the rule to overload related members consistently.'),

  (2, 'Indexers', 'medium',
   'What is an indexer in C#? Show how to declare one, how it differs from a property, and give a use case such as a custom collection or a lookup by name.',
   array['indexer uses this[...] syntax', 'accessed with square brackets like an array', 'can have get and set accessors', 'can be overloaded with different parameter types', 'parameters are not limited to integers', 'useful for custom collections and grid classes', 'validate indexes and handle missing keys'],
   'Should show the declaration syntax and a realistic use.'),

  (2, 'Variance in Generics', 'hard',
   'Explain covariance and contravariance in C# generics. What do the in and out keywords mean, and why can IEnumerable<string> be used as IEnumerable<object> but List<string> cannot be used as List<object>?',
   array['out marks a covariant type parameter used only in output positions', 'in marks a contravariant type parameter used only in input positions', 'IEnumerable<out T> and IComparer<in T>', 'List<T> is invariant because it both reads and writes', 'array covariance is unsafe and can throw ArrayTypeMismatchException', 'variance applies to interfaces and delegates, not classes'],
   'Must explain in and out and why List<T> is invariant.'),

  (2, 'IEnumerable vs IQueryable', 'hard',
   'What is the difference between IEnumerable and IQueryable? Explain expression trees, where filtering runs when using Entity Framework, and the problem with calling ToList too early.',
   array['IEnumerable runs in memory using delegates', 'IQueryable builds an expression tree that a provider translates, for example into SQL', 'Where on IQueryable can run in the database', 'calling ToList or AsEnumerable early loads too much data into memory', 'deferred execution applies to both', 'methods that cannot be translated cause runtime errors', 'inspect the generated SQL'],
   'Should explain where each runs and the performance impact of early materialization.'),

  (2, 'Advanced LINQ', 'hard',
   'Explain GroupBy, Join, SelectMany, Aggregate, Zip, Distinct and OrderBy with ThenBy in LINQ. How would you list the total sales per customer, sorted from highest to lowest?',
   array['GroupBy groups elements by a key', 'Join combines sequences on matching keys', 'SelectMany flattens nested collections', 'Aggregate folds a sequence into one value', 'ThenBy adds secondary sorting', 'group, Sum and OrderByDescending for sales per customer', 'multiple enumeration and deferred execution pitfalls'],
   'Should explain several operators and build the sales per customer query correctly.'),

  (2, 'Pattern Matching', 'medium',
   'What pattern matching features does C# offer? Explain type patterns, property patterns, relational patterns, list patterns and the is and switch expression forms.',
   array['type pattern: if (obj is string s)', 'property pattern: { Age: > 18 }', 'relational and logical patterns using and, or and not', 'switch expressions with patterns', 'list patterns match sequences', 'discard pattern and the default case', 'exhaustiveness warnings'],
   'Should explain at least four pattern kinds with examples.'),

  (2, 'Attributes and Reflection', 'hard',
   'What are attributes in C#, and how does reflection read them? Give examples of built-in and custom attributes, how frameworks such as ASP.NET use them, and the costs of reflection.',
   array['attributes add metadata to code elements', 'examples: Obsolete, Serializable and Required', 'custom attributes derive from Attribute', 'reflection reads types, members and attributes at run time', 'frameworks use attributes for routing and validation', 'reflection is slower and not trimming or AOT friendly', 'source generators are a compile-time alternative'],
   'Should explain attributes and reflection with a framework example and the cost.'),

  (2, 'Cancellation and Timeouts', 'hard',
   'How does cooperative cancellation work with CancellationToken in async code? Explain CancellationTokenSource, passing tokens through method calls, timeouts and handling OperationCanceledException.',
   array['CancellationTokenSource creates and signals the token', 'pass the token down to every async call', 'check IsCancellationRequested or call ThrowIfCancellationRequested', 'CancelAfter for timeouts', 'OperationCanceledException signals cancellation', 'dispose the source', 'linked tokens combine several sources'],
   'Should explain cooperative cancellation and show passing tokens and timeouts.'),

  (2, 'Boxing and Unboxing', 'medium',
   'What are boxing and unboxing in C#? Show examples, explain the performance cost, and how generics help avoid boxing.',
   array['boxing wraps a value type in an object on the heap', 'unboxing extracts the value with a cast', 'unboxing the wrong type throws InvalidCastException', 'extra allocations and garbage collection pressure', 'non-generic collections such as ArrayList box values', 'generic collections such as List<int> avoid boxing', 'passing a struct as an interface also boxes it'],
   'Should explain both operations, the cost and how generics avoid it.'),

  (2, 'Culture and String Comparison', 'medium',
   'Why can string comparison and conversion give different results on different computers? Explain culture-sensitive operations, StringComparison, ordinal comparison, and CultureInfo.InvariantCulture.',
   array['culture affects casing, sorting, number and date formats', 'default string operations may be culture-sensitive', 'StringComparison.Ordinal compares raw character values', 'OrdinalIgnoreCase for identifiers and keys', 'InvariantCulture for machine-readable formats', 'the Turkish i problem', 'specify the comparison explicitly'],
   'Should explain culture issues and recommend explicit comparison types.'),

  (2, 'JSON Serialization', 'medium',
   'How do you serialize and deserialize JSON with System.Text.Json? Explain JsonSerializerOptions, naming policies, attributes such as JsonPropertyName and JsonIgnore, handling unknown or missing fields, and common pitfalls.',
   array['JsonSerializer.Serialize and Deserialize<T>', 'PropertyNamingPolicy camelCase and case-insensitive matching', 'JsonPropertyName renames, JsonIgnore skips', 'missing properties get default values, so validate', 'enums as strings need a converter', 'reuse JsonSerializerOptions instances', 'Newtonsoft.Json as an alternative'],
   'Should show options and attributes and a validation concern.'),

  (2, 'HttpClient', 'hard',
   'How should you use HttpClient correctly? Explain why creating a new HttpClient per request causes problems, IHttpClientFactory, timeouts, checking status codes and reading JSON.',
   array['a new HttpClient per request can exhaust sockets', 'reuse an instance or use IHttpClientFactory', 'typed and named clients', 'set a timeout and use cancellation tokens', 'EnsureSuccessStatusCode or check the status code', 'GetFromJsonAsync reads JSON responses', 'DNS changes are handled by the factory', 'retries with a resilience policy'],
   'Must explain the socket exhaustion problem and the correct usage pattern.'),

  (2, 'Problem Solving: Two Sum', 'medium',
   'How would you find two numbers in an array that add up to a target in C#? Compare brute force with a Dictionary-based solution and state the complexities.',
   array['brute force with nested loops is O(n squared)', 'Dictionary stores seen values and their indexes', 'check for target - current in the dictionary', 'O(n) time and O(n) space', 'handle duplicates and not using the same element twice', 'return indexes or values as required'],
   'Should give both approaches with correct complexities.'),

  (2, 'Problem Solving: Duplicates and Intersection', 'medium',
   'Given two lists of integers, how would you find the duplicates inside one list and the common elements of both lists? Show approaches with HashSet and with LINQ, and discuss complexity.',
   array['HashSet.Add returns false for an existing item, which finds duplicates in one pass', 'GroupBy with Count > 1 is a LINQ alternative', 'Intersect or HashSet.IntersectWith for common elements', 'O(n + m) time with hash sets', 'sorting is an alternative with O(n log n)', 'decide how to treat repeated common values'],
   'Should show hash-based solutions and mention complexity.'),

  -- ============ ROUND 3: ADVANCED / JOB ============
  (3, 'Span, Memory and ref structs', 'hard',
   'What are Span<T> and Memory<T>? Explain why Span<T> is a ref struct, what restrictions follow, and where it reduces allocations, for example when parsing or slicing strings and arrays.',
   array['Span<T> is a view over contiguous memory without copying', 'it can point to arrays, stack memory or native memory', 'as a ref struct it lives only on the stack', 'it cannot be a field of a class, be boxed or be used across await', 'Memory<T> works in async code', 'ReadOnlySpan<char> for string slicing without allocation', 'stackalloc for small temporary buffers'],
   'Should explain the benefit and the ref struct restrictions.'),

  (3, 'Channels and Producer-Consumer', 'hard',
   'How would you implement a producer-consumer pipeline in modern C#? Compare System.Threading.Channels, BlockingCollection and ConcurrentQueue, and explain bounded channels and backpressure.',
   array['Channel<T> offers async producers and consumers', 'writer and reader', 'bounded channels apply backpressure when full', 'unbounded channels can grow without limit', 'complete the writer to signal the end', 'ReadAllAsync consumes with await foreach', 'BlockingCollection blocks threads and suits older code'],
   'Should describe a channel-based design and explain bounded capacity.'),

  (3, 'Configuration and the Options Pattern', 'hard',
   'How does configuration work in .NET? Explain appsettings.json, environment-specific files, environment variables, user secrets, key vaults and the Options pattern with IOptions, IOptionsSnapshot and IOptionsMonitor.',
   array['configuration providers layer on top of each other', 'later sources override earlier ones', 'appsettings.{Environment}.json', 'environment variables in production', 'user secrets for local development, never commit secrets', 'a key vault for production secrets', 'IOptions reads once, Snapshot per request, Monitor supports change notifications', 'validate options at startup'],
   'Should explain layering and secrets handling and the three options interfaces.'),

  (3, 'Logging and Observability', 'hard',
   'How do you do logging and monitoring in a .NET service? Explain ILogger, log levels, structured logging with message templates, correlation ids, metrics and distributed tracing with OpenTelemetry.',
   array['ILogger<T> from dependency injection', 'log levels from Trace to Critical', 'message templates keep structure, for example Order {OrderId} created', 'avoid string interpolation in log calls', 'correlation ids across requests and services', 'metrics and traces with OpenTelemetry', 'never log secrets or personal data', 'centralized log storage and alerts'],
   'Should explain structured logging and the three pillars: logs, metrics and traces.'),

  (3, 'Minimal APIs and API Design', 'hard',
   'Compare minimal APIs with controllers in ASP.NET Core. Discuss routing, validation, ProblemDetails for errors, versioning, status codes and idempotent endpoints.',
   array['minimal APIs map handlers directly with MapGet, MapPost and so on', 'controllers offer conventions, filters and attributes', 'validation with data annotations or a validation library', 'ProblemDetails gives a standard error format', 'API versioning strategies', 'correct status codes: 201, 400, 404 and 409', 'idempotency keys for safe retries of POST', 'DTOs instead of exposing entities'],
   'Should compare the two styles and cover error handling, versioning and idempotency.'),

  (3, 'Caching Strategies', 'hard',
   'How do you add caching to a .NET application? Compare IMemoryCache, distributed caching with Redis and output or response caching. Discuss expiration, invalidation and cache stampede.',
   array['IMemoryCache lives inside one process', 'distributed cache is shared across instances', 'absolute and sliding expiration', 'cache invalidation is hard, so keep time to live short or invalidate on writes', 'cache stampede when many requests miss at once', 'locking or a single-flight pattern prevents it', 'cache only data that is safe to be slightly stale', 'measure the hit rate'],
   'Should compare cache types and discuss invalidation and stampede.'),

  (3, 'Background Services', 'hard',
   'How do you run background work in ASP.NET Core? Explain IHostedService and BackgroundService, scoped services in background tasks, graceful shutdown, error handling, and when to use a queue or a job scheduler instead.',
   array['BackgroundService with ExecuteAsync and a stopping token', 'hosted services are singletons, so create a scope to use scoped services', 'handle exceptions so the loop does not crash', 'honor cancellation for graceful shutdown', 'PeriodicTimer for scheduled work', 'queues or job frameworks such as Hangfire or Quartz for durable jobs', 'multiple instances may run the same job'],
   'Should explain BackgroundService with scoping and shutdown and name an alternative.'),

  (3, 'Resilience with Polly', 'hard',
   'A .NET service calls another service that is sometimes slow or failing. How do you make it resilient? Discuss timeouts, retries with exponential backoff and jitter, circuit breakers, bulkheads, fallbacks and idempotency.',
   array['set timeouts on every call', 'retry only transient failures and idempotent operations', 'exponential backoff with jitter', 'circuit breaker stops calls to a failing service', 'bulkhead isolation limits concurrency', 'fallbacks and graceful degradation', 'Polly or Microsoft.Extensions.Http.Resilience', 'monitor failure rates'],
   'Should describe several protective patterns and when retrying is unsafe.'),

  (3, 'EF Core Concurrency and Transactions', 'hard',
   'How do you handle concurrent updates and transactions in EF Core? Explain concurrency tokens, DbUpdateConcurrencyException, SaveChanges as a unit of work, explicit transactions and execution strategies for retrying.',
   array['two users updating the same row can cause lost updates', 'a concurrency token such as a rowversion column detects conflicts', 'DbUpdateConcurrencyException must be handled by reloading, merging or reporting', 'SaveChanges runs in one transaction by default', 'explicit transactions span several SaveChanges calls', 'execution strategies retry transient failures', 'keep transactions short'],
   'Should explain optimistic concurrency with a token and exception handling.'),

  (3, 'Messaging and the Outbox Pattern', 'hard',
   'In a system where an order service must update its database and also publish an event, what can go wrong? Explain the dual write problem, the outbox pattern, at-least-once delivery and idempotent consumers.',
   array['updating the database and publishing a message are two separate operations', 'a crash between them loses or duplicates events', 'the outbox pattern stores the event in the same database transaction', 'a background publisher sends outbox rows and marks them sent', 'message brokers deliver at least once, so duplicates are possible', 'consumers must be idempotent', 'eventual consistency between services'],
   'Must explain the dual write problem and the outbox pattern with idempotent consumers.'),

  (3, 'Project Structure and Clean Architecture', 'hard',
   'How do you structure a larger .NET solution? Explain layers or Clean Architecture, the dependency rule, where interfaces live, vertical slices as an alternative, and the dangers of over-engineering.',
   array['separate domain, application, infrastructure and presentation concerns', 'dependencies point inward toward the domain', 'interfaces are defined by the inner layer and implemented outside', 'domain logic stays free of framework details', 'vertical slice architecture groups code by feature', 'too many layers and abstractions slow development', 'start simple and split when complexity requires it'],
   'Should explain the dependency rule and give a balanced view of trade-offs.'),

  (3, 'Secure Coding in .NET', 'hard',
   'What are the most important security practices in a .NET web application? Discuss input validation, SQL injection with EF Core and Dapper, XSS, CSRF protection, secrets, HTTPS, password hashing and keeping dependencies updated.',
   array['validate and encode all external input', 'parameterized queries, with EF Core and Dapper parameters', 'Razor encodes output by default, avoid raw HTML output', 'anti-forgery tokens for cookie-based forms', 'never commit secrets, use secret stores', 'HTTPS and secure cookies', 'hash passwords with ASP.NET Core Identity or a slow hash such as PBKDF2 or Argon2', 'scan and update dependencies'],
   'Should cover several areas with concrete practices.'),

  (3, 'Debugging: Boxed Equality and Floating Point', 'hard',
   'What do these print? object a = 1; object b = 1; Console.WriteLine(a == b); Console.WriteLine(a.Equals(b)); Console.WriteLine(0.1 + 0.2 == 0.3); Console.WriteLine(0.1m + 0.2m == 0.3m); Explain each result.',
   array['a == b is False because it compares object references to two separate boxes', 'a.Equals(b) is True because it compares the values', '0.1 + 0.2 == 0.3 is False for binary floating point', '0.1m + 0.2m == 0.3m is True because decimal uses decimal arithmetic', 'compare doubles with a tolerance', 'use decimal for money'],
   'Must give all four results and the reason for each.'),

  (3, 'Problem Solving: LRU Cache', 'hard',
   'How would you implement an LRU cache in C#? Describe the data structures, the O(1) operations, eviction and thread safety.',
   array['Dictionary from key to a LinkedListNode', 'LinkedList keeps usage order with the most recent at the front', 'get moves the node to the front, put adds at the front', 'evict from the tail when capacity is exceeded', 'O(1) get and put', 'lock or a concurrent design for thread safety', 'MemoryCache offers built-in size limits and expiration'],
   'Should describe the dictionary plus linked list design and eviction correctly.'),

  (3, 'Behavioural: Improving a .NET Service', 'hard',
   'Tell me about a time you improved the performance, reliability or maintainability of a .NET application. What did you measure, what did you change, and what was the result?',
   array['a specific, honest example', 'baseline measurements before the change', 'tools used such as profilers, logs or metrics', 'the root cause and options considered', 'the change and how it was rolled out safely', 'measured results afterwards', 'lessons learned'],
   'This is a behavioural question. Reward specific, honest detail with measurements. A vague answer without a concrete example should score low.')
) as v(round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'csharp';