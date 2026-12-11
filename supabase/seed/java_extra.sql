insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, v.round, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  -- ============ ROUND 1: FUNDAMENTALS ============
  (1, 'Key Features of Java', 'easy',
   'What are the key features of Java that made it so widely used? Explain platform independence, automatic memory management, strong typing and the standard library.',
   array['platform independence through bytecode and the JVM', 'object-oriented design', 'automatic garbage collection', 'strong static typing catches errors at compile time', 'large standard library and ecosystem', 'built-in multithreading support', 'no direct pointer arithmetic'],
   'Should name several features and explain at least two of them with a reason.'),

  (1, 'Operators and Precedence', 'easy',
   'Explain the main groups of operators in Java: arithmetic, relational, logical, bitwise and ternary. What is short-circuit evaluation, and how do pre-increment and post-increment differ?',
   array['arithmetic, relational, logical, bitwise and assignment operators', '&& and || short-circuit, & and | do not', 'ternary operator condition ? a : b', 'i++ returns the old value, ++i returns the new value', 'precedence and parentheses', 'integer division truncates'],
   'Must explain short-circuiting and the two increment forms correctly.'),

  (1, 'Arithmetic Pitfalls', 'medium',
   'What happens on integer overflow in Java? Explain integer division, the % operator with negative numbers, division by zero for int versus double, and how to detect overflow.',
   array['int overflow wraps around silently', 'integer division truncates toward zero', '% can be negative, Math.floorMod gives a non-negative result', 'int division by zero throws ArithmeticException', 'double division by zero gives Infinity or NaN', 'Math.addExact and multiplyExact throw on overflow', 'use long or BigInteger for larger values'],
   'Should explain wraparound and the int versus double division by zero difference.'),

  (1, 'char and Unicode', 'medium',
   'How is the char type represented in Java? Explain char arithmetic, the Character class helper methods, and what UTF-16 means for characters outside the basic range.',
   array['char is an unsigned 16-bit UTF-16 code unit', 'char can be used in arithmetic and converts to int', 'example: (char) (a + 1)', 'Character.isDigit, isLetter and toUpperCase', 'some characters need two chars (surrogate pairs)', 'codePoint methods handle full Unicode', 'string length counts chars, not always visible characters'],
   'Should explain that char is numeric and mention Unicode limits.'),

  (1, 'Packages and the main Method', 'easy',
   'What are packages and import statements in Java? Explain the signature public static void main(String[] args) word by word and what the classpath is.',
   array['packages group related classes and avoid name clashes', 'package directory structure mirrors the name', 'import lets you use short class names', 'java.lang is imported automatically', 'public so the JVM can call it, static so no object is needed, void returns nothing', 'args holds command-line arguments', 'classpath tells the JVM where to find classes'],
   'Should explain packages and each part of the main signature.'),

  (1, 'Reading Input', 'easy',
   'How do you read input from the user in Java? Compare Scanner and BufferedReader, and mention a common problem with nextInt followed by nextLine.',
   array['Scanner is convenient for parsing tokens', 'BufferedReader reads lines and is faster for large input', 'nextInt leaves the newline in the buffer', 'a following nextLine returns an empty string', 'close resources with try-with-resources', 'handle InputMismatchException', 'Integer.parseInt converts text to numbers'],
   'Should compare both classes and know the nextInt and nextLine pitfall.'),

  (1, 'Pass by Value', 'medium',
   'Is Java pass by value or pass by reference? Explain what happens when you pass an object to a method and why a swap method for two objects does not work.',
   array['Java always passes by value', 'for objects the value is a copy of the reference', 'the method can change the object state through the reference', 'reassigning the parameter does not affect the caller', 'a swap method cannot swap the caller variables', 'primitives are copied completely'],
   'Must state that Java is pass by value and distinguish mutation from reassignment.'),

  (1, 'Initialization Order', 'medium',
   'In what order do static blocks, instance initializer blocks, field initializers and constructors run when an object is created? What changes with inheritance?',
   array['static initializers run once when the class is loaded', 'parent class static blocks run before child static blocks', 'then parent instance initializers and constructor', 'then child instance initializers and constructor', 'field initializers and instance blocks run in the order written', 'calling an overridable method from a constructor is risky'],
   'Should give the correct order including the inheritance case.'),

  (1, 'Arrays Utility and 2D Arrays', 'medium',
   'How do you work with arrays using the Arrays class? Cover toString, sort, copyOf, fill and equals, why == on arrays is wrong, and how two-dimensional and jagged arrays work.',
   array['Arrays.toString and deepToString print contents', 'Arrays.sort and binarySearch', 'Arrays.copyOf and copyOfRange', 'Arrays.fill', 'Arrays.equals compares contents, == compares references', 'a 2D array is an array of arrays', 'rows can have different lengths (jagged arrays)'],
   'Should show the main helper methods and explain content versus reference equality.'),

  (1, 'Naming Conventions and Javadoc', 'easy',
   'What are the standard Java naming conventions for classes, methods, variables and constants? What is Javadoc and why does clean naming matter?',
   array['classes in PascalCase', 'methods and variables in camelCase', 'constants in UPPER_SNAKE_CASE', 'packages in lowercase', 'Javadoc comments with /** */ generate documentation', 'tags such as @param and @return', 'readable names reduce the need for comments'],
   'Should list the conventions correctly and explain Javadoc.'),

  (1, 'Enums', 'medium',
   'What is an enum in Java? Show how to add fields and methods, use an enum in a switch, and explain values(), valueOf() and EnumMap.',
   array['enum is a fixed set of named constants and is a class', 'enums can have fields, constructors and methods', 'values() returns all constants', 'valueOf converts a string and throws on invalid input', 'switch works with enums', 'EnumMap and EnumSet are efficient', 'enums are type-safe singletons'],
   'Should show an enum with fields and explain values and valueOf.'),

  (1, 'Object Class and toString', 'medium',
   'What is the Object class? List its important methods, and explain why you should override toString and what the default output looks like.',
   array['every class extends Object implicitly', 'toString, equals, hashCode, getClass, clone', 'default toString prints class name and hash code', 'override toString for readable logging and debugging', 'getClass returns runtime type information', 'equals and hashCode are overridden together'],
   'Should explain that every class extends Object and the purpose of toString.'),

  (1, 'String Methods and Formatting', 'easy',
   'Name useful String methods such as substring, indexOf, split, trim, replace, compareTo and join. How do String.format, printf and text blocks work?',
   array['substring, indexOf, charAt and length', 'split with a regular expression', 'trim, strip and isBlank', 'replace and replaceAll', 'compareTo for ordering and equalsIgnoreCase', 'String.join and String.valueOf', 'format specifiers such as %d, %s and %.2f', 'text blocks use triple quotes'],
   'Should name several methods and show format specifiers.'),

  (1, 'var and Type Inference', 'medium',
   'What does the var keyword do in Java 10 and later? Where can you use it, where can you not, and does it make Java dynamically typed?',
   array['local variable type inference', 'the compiler infers the type from the initializer', 'Java stays statically typed', 'only for local variables with an initializer', 'not for fields, parameters or return types', 'helps with long generic types', 'avoid it when it hides the type'],
   'Must state that var is compile-time inference and list where it can be used.'),

  (1, 'Math and Random Numbers', 'easy',
   'What does the Math class provide? Compare Math.random, java.util.Random, ThreadLocalRandom and SecureRandom, and say which one you would use for generating a password reset token.',
   array['Math has abs, pow, sqrt, round, floor, ceil, max and min', 'Math.random returns a double between 0 and 1', 'Random is a pseudo-random generator', 'ThreadLocalRandom is better for concurrent code', 'SecureRandom is cryptographically strong', 'use SecureRandom for tokens and passwords', 'seeding gives repeatable sequences'],
   'Must recommend SecureRandom for tokens and explain why.'),

  -- ============ ROUND 2: INTERMEDIATE ============
  (2, 'Inner and Nested Classes', 'medium',
   'Explain static nested classes, inner (non-static) classes, local classes and anonymous classes. When would you use each, and how does an inner class access the outer instance?',
   array['static nested class does not need an outer instance', 'inner class holds a reference to the outer object', 'access outer fields with Outer.this', 'local classes are declared inside methods', 'anonymous classes implement an interface or extend a class inline', 'lambdas replace many anonymous classes', 'inner classes can cause memory leaks through the hidden outer reference'],
   'Should distinguish the four kinds and explain the outer reference.'),

  (2, 'Functional Interfaces', 'medium',
   'What is a functional interface? Describe Function, Predicate, Consumer and Supplier, method references, and how you would write your own functional interface.',
   array['an interface with exactly one abstract method', '@FunctionalInterface annotation', 'Function transforms, Predicate tests, Consumer accepts and Supplier provides', 'BiFunction, UnaryOperator and BinaryOperator', 'method references such as String::length', 'default methods allow chaining such as andThen and negate'],
   'Should explain the four core interfaces and method references.'),

  (2, 'Optional', 'medium',
   'What is Optional and what problem does it solve? Show how to use map, orElse, orElseGet and orElseThrow, and name situations where Optional should not be used.',
   array['container that may or may not hold a value', 'makes absence explicit in return types', 'map, flatMap, filter and ifPresent', 'orElse evaluates eagerly, orElseGet lazily', 'orElseThrow for required values', 'avoid Optional for fields, parameters and collections', 'Optional.get without checking defeats the purpose'],
   'Should explain the main methods and the situations where Optional is misused.'),

  (2, 'Streams and Collectors', 'hard',
   'How do you group and summarize data with the Stream API? Explain map versus flatMap, groupingBy, partitioningBy, counting and joining, and when parallel streams are a bad idea.',
   array['map transforms each element, flatMap flattens nested streams', 'Collectors.groupingBy groups into a Map', 'partitioningBy splits into true and false groups', 'downstream collectors such as counting and summingInt', 'Collectors.joining builds strings', 'streams are lazy and consumed once', 'parallel streams need independent, CPU-heavy work and can hurt with small data or shared state'],
   'Should explain flatMap and groupingBy with an example and give a fair warning about parallel streams.'),

  (2, 'Iterator and Iterable', 'medium',
   'What is the difference between Iterator and Iterable? How would you make your own class usable in a for-each loop?',
   array['Iterable provides an iterator via iterator()', 'Iterator has hasNext and next, and optionally remove', 'for-each works on anything Iterable', 'implement Iterable<T> and return an Iterator<T>', 'keep iteration state inside the iterator, not the collection', 'ListIterator supports both directions'],
   'Should explain both interfaces and show how a custom class becomes iterable.'),

  (2, 'Map Implementations', 'medium',
   'Compare HashMap, LinkedHashMap and TreeMap. How do ordering, performance and null handling differ, and when would you choose each?',
   array['HashMap has no ordering guarantee and O(1) average operations', 'LinkedHashMap keeps insertion or access order', 'access order enables simple LRU caches', 'TreeMap is sorted by key with O(log n) operations', 'TreeMap needs Comparable keys or a Comparator', 'TreeMap rejects null keys with natural ordering', 'ConcurrentHashMap for concurrency'],
   'Should compare the three on ordering and complexity and match them to use cases.'),

  (2, 'Queue, Deque and PriorityQueue', 'medium',
   'Explain Queue, Deque and PriorityQueue in Java. How would you use PriorityQueue to get the top k largest elements, and what is its time complexity?',
   array['Queue is first in first out', 'Deque supports both ends and can act as a stack', 'ArrayDeque is the usual choice for a stack or queue', 'PriorityQueue is a binary heap ordered by a comparator', 'offer, poll and peek operations', 'keep a min-heap of size k for the top k, O(n log k)', 'iteration order of a PriorityQueue is not sorted'],
   'Should explain the interfaces and the min-heap approach for top k.'),

  (2, 'Custom Exceptions and Chaining', 'medium',
   'When should you create a custom exception, and should it be checked or unchecked? Explain exception chaining with a cause and common bad practices such as swallowing exceptions.',
   array['create custom exceptions for domain-specific failures', 'checked exceptions force callers to handle them, unchecked do not', 'many modern designs prefer unchecked exceptions', 'chain the original exception as the cause', 'do not catch Exception and ignore it', 'log or rethrow, not both', 'include a helpful message and keep stack traces'],
   'Should discuss checked versus unchecked design and exception chaining.'),

  (2, 'File I/O', 'medium',
   'How do you read and write files in Java? Compare the classic java.io streams and readers with java.nio.file (Files and Path), and explain how to read a large file without loading it all into memory.',
   array['byte streams versus character readers and writers', 'BufferedReader and BufferedWriter for efficiency', 'Path and Files in java.nio.file', 'Files.readAllLines, Files.writeString and Files.lines', 'Files.lines streams lazily for large files', 'specify the charset such as UTF-8', 'close resources with try-with-resources'],
   'Should show both APIs and a streaming approach for large files.'),

  (2, 'Serialization', 'hard',
   'What is Java serialization? Explain Serializable, serialVersionUID, the transient keyword, and why deserializing untrusted data is dangerous.',
   array['converts an object graph to bytes and back', 'class implements Serializable', 'serialVersionUID checks version compatibility', 'transient fields are skipped', 'static fields are not serialized', 'deserialization of untrusted data can execute malicious code', 'JSON or other formats are often safer'],
   'Must explain the basics and the security risk of deserialization.'),

  (2, 'Reflection and Annotations', 'hard',
   'What are reflection and annotations in Java? Give examples of how frameworks use them, and name the costs and risks of reflection.',
   array['reflection inspects and manipulates classes, fields and methods at runtime', 'Class, Method and Field objects', 'annotations add metadata, with retention policies', 'frameworks such as Spring and JUnit read annotations', 'reflection is slower and bypasses compile-time checks', 'can break encapsulation with setAccessible', 'module system and security restrictions'],
   'Should explain both features with framework examples and the costs.'),

  (2, 'Date and Time API', 'medium',
   'How does the java.time API improve on Date and Calendar? Explain LocalDate, LocalDateTime, ZonedDateTime, Instant, Duration and Period, and DateTimeFormatter.',
   array['java.time types are immutable and thread-safe', 'LocalDate has no time or zone', 'ZonedDateTime includes a time zone', 'Instant is a point on the timeline in UTC', 'Duration for time-based and Period for date-based amounts', 'DateTimeFormatter formats and parses', 'store UTC and convert for display'],
   'Should compare the old and new APIs and explain the main types.'),

  (2, 'Modern Java Features', 'medium',
   'Which modern Java features make code shorter and safer? Explain records, sealed classes, switch expressions, pattern matching for instanceof and text blocks.',
   array['records are concise immutable data carriers', 'sealed classes restrict which classes can extend them', 'switch expressions return values and avoid fall-through', 'pattern matching for instanceof removes casts', 'text blocks for multi-line strings', 'var for local type inference', 'long-term support versions'],
   'Should explain several features with a realistic benefit for each.'),

  (2, 'Problem Solving: First Non-Repeating Character', 'medium',
   'How would you find the first non-repeating character in a string? Describe the approach, its complexity, and how it handles uppercase letters and an empty result.',
   array['count the frequency of each character in one pass', 'use a LinkedHashMap, HashMap or an int array', 'a second pass finds the first character with count 1', 'O(n) time and O(1) or O(k) space', 'decide how to handle case and spaces', 'return a sentinel value or Optional when none exists'],
   'Should give a two-pass or ordered-map solution with complexity and edge cases.'),

  (2, 'Problem Solving: Binary Search', 'medium',
   'Explain how binary search works and write or describe an implementation on a sorted array. What are the common bugs, and what is the time complexity?',
   array['requires a sorted array', 'compare the middle element and discard half', 'O(log n) time and O(1) space for the iterative version', 'compute the middle as low + (high - low) / 2 to avoid overflow', 'loop condition low <= high', 'return -1 or an insertion point when not found', 'off-by-one errors'],
   'Should describe a correct algorithm and mention the overflow-safe midpoint.'),

  -- ============ ROUND 3: ADVANCED / JOB ============
  (3, 'CompletableFuture', 'hard',
   'What is CompletableFuture? Show how to chain asynchronous steps with thenApply, thenCompose and thenCombine, run several calls in parallel with allOf, and handle errors with exceptionally or handle.',
   array['non-blocking asynchronous pipelines', 'supplyAsync runs work on a thread pool', 'thenApply transforms a result, thenCompose chains another future', 'thenCombine merges two independent futures', 'allOf waits for several futures', 'exceptionally and handle deal with failures', 'use a custom executor for blocking work and avoid blocking with get'],
   'Should explain chaining and parallel composition and error handling.'),

  (3, 'Java Memory Model', 'hard',
   'What is the Java Memory Model? Explain visibility, reordering, the happens-before relationship, and why a non-volatile flag can cause a loop to run forever.',
   array['threads may cache values and the compiler may reorder', 'happens-before defines guaranteed visibility', 'volatile writes are visible to later reads', 'synchronized blocks and thread start and join create happens-before edges', 'a non-volatile stop flag may never be seen by the worker thread', 'final fields are safely published after construction', 'safe publication of objects'],
   'Should explain visibility and happens-before with the stop-flag example.'),

  (3, 'Class Loading', 'hard',
   'How does the JVM load classes? Explain loading, linking and initialization, the bootstrap, platform and application class loaders, and the parent delegation model.',
   array['phases: loading, linking (verify, prepare, resolve) and initialization', 'bootstrap, platform and application class loaders', 'parent delegation asks the parent first', 'prevents core classes from being replaced', 'ClassNotFoundException versus NoClassDefFoundError', 'custom class loaders in application servers and plugins', 'static initializers run on first use'],
   'Should describe the phases and delegation and distinguish the two errors.'),

  (3, 'Choosing a Garbage Collector', 'hard',
   'How do you choose and tune a garbage collector for a Java service? Compare G1, ZGC and Parallel GC, explain pause time versus throughput, and describe how you would read GC logs.',
   array['throughput versus latency trade-off', 'G1 is a balanced default with region-based collection', 'ZGC targets very low pause times for large heaps', 'Parallel GC maximizes throughput for batch jobs', 'set heap size with -Xms and -Xmx', 'enable GC logging and analyze pauses and frequency', 'fix allocation behavior before tuning flags'],
   'Should compare collectors by goal and describe a measurement-based tuning approach.'),

  (3, 'JDBC and Connection Pooling', 'hard',
   'How does JDBC work? Explain PreparedStatement versus Statement, transactions, batch updates, and why a connection pool such as HikariCP is used.',
   array['DriverManager or DataSource provides connections', 'PreparedStatement prevents SQL injection and allows reuse', 'transactions with setAutoCommit(false), commit and rollback', 'batch updates reduce round trips', 'opening connections is expensive, pools reuse them', 'always close connections, statements and result sets', 'pool size and timeouts'],
   'Should explain prepared statements, transactions and the purpose of pooling.'),

  (3, 'Spring Boot REST Flow', 'hard',
   'Describe how a request flows through a Spring Boot REST application. Cover controllers, services, repositories, validation, exception handling with @ControllerAdvice, and configuration.',
   array['DispatcherServlet routes to a controller', 'controller handles HTTP, service holds business logic, repository handles data', 'request body binding and validation with annotations', '@ControllerAdvice and @ExceptionHandler for consistent errors', 'proper status codes', 'configuration with application properties and profiles', 'dependency injection wires the layers'],
   'Should describe the layered flow and consistent error handling.'),

  (3, 'JPA and Hibernate', 'hard',
   'What problems come up when using JPA and Hibernate? Explain the entity lifecycle, lazy versus eager loading, the N+1 problem, LazyInitializationException and how @Transactional works.',
   array['entity states: transient, managed, detached and removed', 'persistence context tracks changes', 'lazy loading fetches related data on demand', 'N+1 queries fixed with join fetch or entity graphs', 'LazyInitializationException occurs outside a session', '@Transactional uses proxies and fails on self-invocation', 'inspect the generated SQL'],
   'Should explain the lifecycle and give at least two real pitfalls with fixes.'),

  (3, 'Resilience in Microservices', 'hard',
   'Service A calls service B, and B becomes slow. What can go wrong, and what patterns protect A? Discuss timeouts, retries with backoff, circuit breakers, bulkheads and idempotency.',
   array['threads pile up waiting on a slow dependency', 'always set timeouts', 'retry only idempotent operations, with backoff and jitter', 'circuit breaker stops calling a failing service', 'bulkheads isolate resources', 'fallbacks and graceful degradation', 'monitor latency and error rates'],
   'Should explain cascading failure and several protective patterns with their trade-offs.'),

  (3, 'Logging and Monitoring', 'hard',
   'How do you do logging and monitoring in a Java service? Explain SLF4J with a logging backend, log levels, correlation ids with MDC, metrics, and what you should never log.',
   array['SLF4J is a facade over backends such as Logback', 'use levels appropriately', 'parameterized messages avoid string concatenation cost', 'MDC carries a request or correlation id', 'metrics such as latency, throughput and error rate', 'never log passwords, tokens or personal data', 'centralize logs and set alerts'],
   'Should cover logging practice and metrics, including what to avoid logging.'),

  (3, 'Application Security', 'hard',
   'What security practices matter in a Java web application? Discuss password hashing, SQL injection, deserialization risks, secrets management, dependency vulnerabilities and the OWASP Top 10.',
   array['hash passwords with bcrypt, Argon2 or PBKDF2, never store plain text', 'parameterized queries', 'avoid deserializing untrusted data', 'keep secrets out of source code', 'scan and update dependencies', 'validate input and encode output', 'OWASP Top 10 as a checklist', 'least privilege'],
   'Should cover several areas with concrete practices.'),

  (3, 'Testing with JUnit and Mockito', 'hard',
   'How do you test Java code with JUnit 5 and Mockito? Explain unit versus integration tests, mocking and stubbing, verifying interactions, and the dangers of over-mocking.',
   array['arrange, act, assert', 'JUnit 5 annotations such as @Test and @BeforeEach', 'Mockito creates mocks and stubs methods', 'verify checks interactions', 'integration tests use real components such as a test database', 'over-mocking tests implementation details and breaks on refactoring', 'test edge cases and failure paths'],
   'Should explain mocking and its limits and distinguish test levels.'),

  (3, 'Problem Solving: LRU Cache', 'hard',
   'How would you implement an LRU cache in Java? Show the simple LinkedHashMap approach with removeEldestEntry, and describe how you would build it yourself with a HashMap and a doubly linked list, including thread safety.',
   array['LinkedHashMap with accessOrder true', 'override removeEldestEntry to evict when size exceeds capacity', 'manual design: HashMap from key to node plus a doubly linked list', 'move accessed nodes to the head, evict from the tail', 'O(1) get and put', 'not thread-safe by default', 'synchronize or use a library such as Caffeine'],
   'Should show both approaches and mention thread safety.'),

  (3, 'Virtual Threads', 'hard',
   'What are virtual threads in modern Java? How do they differ from platform threads, when do they help, and what should you be careful about?',
   array['lightweight threads managed by the JVM', 'platform threads map to operating system threads', 'virtual threads suit many blocking I/O tasks', 'write simple blocking code that scales', 'no benefit for CPU-bound work', 'avoid pooling virtual threads and avoid long pinning from synchronized blocks', 'limit access to scarce resources with semaphores'],
   'Should explain the benefit for blocking I/O and the main cautions.'),

  (3, 'Debugging: finally and return', 'hard',
   'What does this method return? try { return 1; } finally { return 2; } Explain what happens, and what happens if the finally block modifies a returned variable or throws an exception.',
   array['returns 2', 'finally always runs and its return overrides the earlier return', 'a return inside finally also discards any exception from the try block', 'modifying a primitive variable in finally does not change the already evaluated return value', 'modifying a returned object changes that object', 'avoid return and throw inside finally', 'finally does not run if the JVM exits or the thread is killed'],
   'Must give the correct result and explain why return in finally is a bad idea.'),

  (3, 'Behavioural: Production Incident', 'hard',
   'Tell me about a production incident you handled or learned from. What was the impact, how did you find the cause, how did you fix it, and what changed afterwards to prevent it?',
   array['a specific, honest example', 'clear impact and timeline', 'how the cause was investigated with logs, metrics or dumps', 'the fix and how it was rolled out safely', 'communication with others during the incident', 'follow-up actions such as tests, alerts or process changes', 'blameless attitude and lessons learned'],
   'This is a behavioural question. Reward specific, honest detail and learning. A vague answer without a concrete incident should score low.')
) as v(round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'java';