insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, v.round, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  -- ============ ROUND 1: FUNDAMENTALS ============
  (1, 'JVM, JRE and JDK', 'easy',
   'What is the difference between the JDK, JRE and JVM? Explain how a Java source file becomes a running program.',
   array['JDK contains the compiler and development tools', 'JRE contains the libraries needed to run programs', 'JVM executes bytecode', 'javac compiles .java files into .class bytecode', 'platform independence: write once, run anywhere', 'JIT compilation'],
   'Should distinguish the three correctly and describe the compile-then-run flow with bytecode. Bonus for mentioning the JIT compiler.'),

  (1, 'Data Types', 'easy',
   'What are the primitive data types in Java, and how do they differ from reference types?',
   array['eight primitives: byte, short, int, long, float, double, char, boolean', 'primitives store the value directly', 'reference types store a reference to an object', 'default values and null', 'wrapper classes'],
   'Should list the primitives and clearly explain value versus reference. Bonus for default values or wrapper classes.'),

  (1, 'Variables', 'easy',
   'Explain local, instance and static variables. Where is each one stored or visible, and what default values do they get?',
   array['local variables live inside methods and must be initialized before use', 'instance variables belong to each object', 'static variables are shared across the class', 'fields get default values such as 0, false and null', 'scope and lifetime'],
   'Should separate the three kinds by scope and lifetime and know that only fields get default values.'),

  (1, 'Strings', 'medium',
   'Why are Strings immutable in Java? Explain the string pool and how == differs from equals() for strings.',
   array['String objects cannot be changed after creation', 'string pool reuses literals', 'new String creates a separate object', '== compares references', 'equals() compares content', 'benefits: security, thread safety, caching of hash code'],
   'Must explain the == versus equals() difference with the pool. Strong answers give reasons for immutability.'),

  (1, 'String Classes', 'medium',
   'What is the difference between String, StringBuilder and StringBuffer? When would you use each one?',
   array['String is immutable', 'StringBuilder is mutable and not thread-safe', 'StringBuffer is mutable and synchronized', 'repeated concatenation in a loop is slow with String', 'StringBuilder is the usual choice in single-threaded code'],
   'Should compare mutability and thread safety and give a sensible use case for each.'),

  (1, 'Type Casting', 'easy',
   'Explain implicit and explicit type casting in Java. What happens when you assign a double value to an int?',
   array['widening conversion is automatic', 'narrowing needs an explicit cast', 'casting a double to int truncates the decimal part', 'possible loss of data or overflow', 'example: int x = (int) 3.9 gives 3'],
   'Should distinguish widening from narrowing and mention data loss with an example.'),

  (1, 'Control Flow', 'easy',
   'What is the difference between if-else and switch? What is new in modern switch expressions?',
   array['if-else handles ranges and complex conditions', 'switch selects among discrete values', 'break and fall-through', 'switch supports strings and enums', 'arrow syntax and switch expressions that return a value'],
   'Should explain when each is suitable. Bonus for fall-through and modern switch expressions.'),

  (1, 'Loops', 'easy',
   'Explain the for, while, do-while and enhanced for loops. When would you choose each?',
   array['for loop when the number of iterations is known', 'while checks the condition first', 'do-while runs at least once', 'enhanced for loop iterates arrays and collections', 'break and continue'],
   'Should describe all four and give a reasonable use for each. Bonus for noting that do-while always runs once.'),

  (1, 'Arrays', 'easy',
   'How do you declare and initialize an array in Java? What happens if you access an index outside its bounds?',
   array['syntax such as int[] a = new int[5]', 'fixed size once created', 'default values for elements', 'length property', 'ArrayIndexOutOfBoundsException', 'multi-dimensional arrays'],
   'Should show correct declaration and initialization and name the exception for an invalid index.'),

  (1, 'Method Overloading', 'medium',
   'What is method overloading? How does Java decide which overloaded method to call?',
   array['same method name with different parameter lists', 'resolved at compile time', 'return type alone cannot distinguish overloads', 'type promotion and the closest match', 'varargs'],
   'Should define overloading correctly and explain that it is resolved at compile time. Bonus for type promotion.'),

  (1, 'Constructors', 'easy',
   'What is a constructor? Explain default and parameterized constructors and what this() does.',
   array['same name as the class and no return type', 'default constructor is provided only if none is written', 'parameterized constructor sets initial state', 'constructor overloading', 'this() calls another constructor of the same class'],
   'Should explain both kinds and constructor chaining with this().'),

  (1, 'static Keyword', 'medium',
   'What does the static keyword mean for variables, methods and blocks? Why is the main method static?',
   array['static members belong to the class, not an object', 'shared by all instances', 'static methods cannot use instance members directly', 'static block runs once when the class loads', 'main is static so the JVM can call it without creating an object'],
   'Should cover variables and methods and explain why main is static.'),

  (1, 'final Keyword', 'medium',
   'What are the uses of the final keyword for variables, methods and classes?',
   array['final variable cannot be reassigned', 'final reference does not make the object immutable', 'final method cannot be overridden', 'final class cannot be extended', 'String is a final class'],
   'Should cover all three uses and know that a final reference can still point to a changeable object.'),

  (1, 'Access Modifiers', 'easy',
   'Explain public, protected, default (package-private) and private access modifiers.',
   array['public is visible everywhere', 'protected is visible in the package and in subclasses', 'default is visible within the package', 'private is visible only inside the class', 'encapsulation'],
   'Should explain all four levels correctly. Bonus for linking them to encapsulation.'),

  (1, 'Wrapper Classes', 'medium',
   'What are wrapper classes? Explain autoboxing and unboxing and one pitfall to watch for.',
   array['Integer, Double and others wrap primitives', 'needed for collections and generics', 'autoboxing converts a primitive to a wrapper automatically', 'unboxing converts back', 'NullPointerException when unboxing null', 'Integer cache and == pitfall'],
   'Should explain boxing and unboxing and give a real pitfall such as null unboxing or == on wrapper objects.'),

  -- ============ ROUND 2: INTERMEDIATE ============
  (2, 'OOP Principles', 'medium',
   'Explain the four pillars of object-oriented programming and show how each one appears in Java.',
   array['encapsulation with private fields and getters or setters', 'inheritance with extends', 'polymorphism through overriding and overloading', 'abstraction with abstract classes and interfaces', 'objects and classes'],
   'Should name all four pillars and connect each to Java features with a small example.'),

  (2, 'Abstract Class vs Interface', 'medium',
   'What is the difference between an abstract class and an interface? When would you choose one over the other?',
   array['abstract class can have state and constructors', 'class can extend only one class but implement many interfaces', 'interface defines a contract', 'default and static methods in interfaces since Java 8', 'abstract class for shared base behaviour, interface for capabilities'],
   'Should compare both and give a sensible rule for choosing. Bonus for default methods.'),

  (2, 'Polymorphism and Overriding', 'medium',
   'What is method overriding and runtime polymorphism? What rules must an overriding method follow?',
   array['child class provides its own implementation', 'dynamic method dispatch picks the method at runtime', '@Override annotation', 'same signature and compatible return type', 'access cannot be more restrictive', 'static methods are hidden, not overridden'],
   'Should explain runtime dispatch and list the main overriding rules.'),

  (2, 'Constructor Chaining', 'medium',
   'In what order are constructors executed in an inheritance chain? What does super() do?',
   array['parent constructor runs before the child constructor', 'super() is added implicitly if not written', 'super(args) selects a parent constructor', 'field initializers run before the constructor body', 'this() versus super()'],
   'Must state that the parent runs first and explain implicit and explicit super() calls.'),

  (2, 'Exception Handling', 'medium',
   'Explain checked and unchecked exceptions, the difference between throw and throws, and how try, catch and finally work.',
   array['checked exceptions must be handled or declared', 'unchecked exceptions extend RuntimeException', 'throw raises an exception, throws declares it', 'catch handles specific exceptions', 'finally runs for cleanup', 'creating custom exceptions'],
   'Should distinguish checked from unchecked and explain throw versus throws. Bonus for custom exceptions.'),

  (2, 'try-with-resources', 'medium',
   'What is try-with-resources and how is it better than closing resources in a finally block?',
   array['resources implement AutoCloseable', 'closed automatically in reverse order', 'less boilerplate and fewer leaks', 'suppressed exceptions', 'examples: files, database connections'],
   'Should explain automatic closing and why it is safer than manual finally blocks.'),

  (2, 'Collections Framework', 'medium',
   'Give an overview of the Java Collections Framework. How do List, Set, Map and Queue differ, and which implementations would you pick?',
   array['List is ordered and allows duplicates', 'Set holds unique elements', 'Map stores key-value pairs', 'Queue and Deque for processing order', 'ArrayList, HashSet, HashMap, TreeMap, LinkedList', 'choose by access pattern and ordering'],
   'Should explain the four interfaces and give sensible implementation choices.'),

  (2, 'ArrayList vs LinkedList', 'medium',
   'Compare ArrayList and LinkedList. How do their performance characteristics differ for get, add and remove operations?',
   array['ArrayList uses a dynamic array', 'LinkedList uses a doubly linked list', 'ArrayList has O(1) random access', 'LinkedList is faster for insertions and removals at known positions', 'ArrayList is usually the better default', 'memory overhead of nodes'],
   'Should compare structure and complexity correctly. Strong answers admit that ArrayList is usually the better default.'),

  (2, 'HashMap Internals', 'hard',
   'How does HashMap work internally? Explain hashing, buckets, collisions, load factor and what changed in Java 8.',
   array['hashCode decides the bucket', 'equals() resolves keys in the same bucket', 'collisions stored in a linked list', 'treeification of long buckets in Java 8', 'default load factor 0.75 and resizing', 'one null key allowed', 'not thread-safe'],
   'Should explain bucket lookup and collision handling and mention resizing. Strong answers mention treeification and thread safety.'),

  (2, 'equals and hashCode', 'medium',
   'What is the contract between equals() and hashCode()? What goes wrong if you override only one of them?',
   array['equal objects must have equal hash codes', 'unequal objects may share a hash code', 'HashMap and HashSet depend on both', 'overriding only equals breaks lookups', 'use fields consistently in both methods'],
   'Must state the contract and describe the practical bug with hash-based collections.'),

  (2, 'Comparable vs Comparator', 'medium',
   'What is the difference between Comparable and Comparator? Show how you would sort a list of employees by salary and then by name.',
   array['Comparable defines natural ordering with compareTo', 'Comparator defines external ordering with compare', 'Collections.sort and List.sort', 'Comparator.comparing and thenComparing', 'lambda or method reference'],
   'Should explain both interfaces and show a multi-field sort. Bonus for modern Comparator helper methods.'),

  (2, 'Generics', 'medium',
   'What are generics and why were they introduced? Explain type erasure and wildcards at a basic level.',
   array['compile-time type safety', 'avoids casting and ClassCastException', 'generic classes and methods', 'type erasure removes type information at runtime', 'wildcards such as ? extends T and ? super T', 'primitives cannot be type arguments'],
   'Should explain the benefit and mention type erasure. Bonus for wildcards.'),

  (2, 'Lambdas and Streams', 'medium',
   'What is a lambda expression and a functional interface? How would you use the Stream API to filter, transform and collect data?',
   array['functional interface has one abstract method', 'lambda syntax and method references', 'stream pipeline: source, intermediate operations, terminal operation', 'filter, map and collect', 'streams are lazy and do not modify the source', 'Optional'],
   'Should explain lambdas and a simple stream pipeline with correct operations.'),

  (2, 'Problem Solving: Anagrams', 'medium',
   'How would you check whether two strings are anagrams? Describe two approaches and their time complexity.',
   array['sort both strings and compare, O(n log n)', 'count character frequencies, O(n)', 'handle case and spaces', 'compare lengths first', 'use an int array or HashMap for counts'],
   'Should give two correct approaches with complexities and consider edge cases.'),

  (2, 'Immutable Classes', 'medium',
   'How do you design an immutable class in Java? Why would you want one?',
   array['declare the class final', 'private final fields', 'no setters', 'initialize all fields in the constructor', 'defensive copies of mutable fields', 'thread safety and safe sharing', 'example: String'],
   'Should list the design rules and explain the benefits. Strong answers mention defensive copying.'),

  -- ============ ROUND 3: ADVANCED / JOB ============
  (3, 'Multithreading Basics', 'hard',
   'What are the ways to create and run a thread in Java? Explain the difference between start() and run(), and between Runnable and Callable.',
   array['extend Thread or implement Runnable', 'start() creates a new thread, run() executes in the current thread', 'Callable returns a result and can throw checked exceptions', 'Future to get the result', 'prefer Runnable or an executor over extending Thread', 'thread life cycle'],
   'Must explain start versus run and Runnable versus Callable.'),

  (3, 'Synchronization', 'hard',
   'What is a race condition? Explain synchronized, volatile and atomic classes, and when you would use each.',
   array['race condition from unsynchronized shared state', 'synchronized gives mutual exclusion and visibility', 'volatile guarantees visibility but not atomicity', 'AtomicInteger and compare-and-swap', 'ReentrantLock as an alternative', 'keep critical sections small'],
   'Should explain the problem and distinguish the tools, especially that volatile does not make count++ atomic.'),

  (3, 'Deadlock', 'hard',
   'What is a deadlock? Describe how it can happen and how you would prevent or detect it.',
   array['threads wait for each other forever', 'four conditions: mutual exclusion, hold and wait, no preemption, circular wait', 'two threads taking two locks in opposite order', 'prevent with consistent lock ordering or tryLock with timeout', 'detect with a thread dump or jstack'],
   'Should give a concrete example and at least one prevention strategy and one detection method.'),

  (3, 'Executors and Thread Pools', 'hard',
   'Why use an ExecutorService instead of creating a new Thread for each task? What should you consider when sizing and shutting down a thread pool?',
   array['reuses threads and limits resource use', 'fixed, cached and scheduled pools', 'submit tasks and use Future', 'size depends on CPU-bound versus I/O-bound work', 'shutdown and awaitTermination', 'bounded queues to avoid memory problems'],
   'Should explain the benefits and show awareness of pool sizing and clean shutdown.'),

  (3, 'JVM Memory and Garbage Collection', 'hard',
   'Describe the main areas of JVM memory and how garbage collection works at a high level.',
   array['heap, stack and metaspace', 'young and old generations', 'objects become unreachable and are collected', 'minor and major collections', 'stop-the-world pauses', 'tuning options and GC logs'],
   'Should describe the memory areas and the generational idea. Bonus for pauses and tuning.'),

  (3, 'Memory Leaks', 'hard',
   'Java has garbage collection, yet applications can still leak memory. How can that happen, and how would you find the cause in production?',
   array['objects still referenced are never collected', 'static collections that keep growing', 'unclosed resources and listeners', 'caches without eviction', 'heap dump analysis with a tool such as VisualVM or Eclipse MAT', 'monitor heap usage over time'],
   'Should give realistic causes and a concrete investigation approach with heap dumps.'),

  (3, 'Concurrent Collections', 'hard',
   'What is the difference between HashMap, Hashtable, Collections.synchronizedMap and ConcurrentHashMap? Which would you use in a multithreaded service?',
   array['HashMap is not thread-safe', 'Hashtable locks the whole table', 'synchronizedMap wraps with a single lock', 'ConcurrentHashMap allows concurrent reads and fine-grained writes', 'no null keys or values in ConcurrentHashMap', 'atomic methods such as putIfAbsent and compute'],
   'Should compare locking strategies and recommend ConcurrentHashMap with reasons.'),

  (3, 'Singleton Pattern', 'hard',
   'Explain the Singleton design pattern. How do you implement a thread-safe singleton in Java, and what are the pitfalls?',
   array['private constructor and a single instance', 'eager initialization', 'synchronized getInstance or double-checked locking with volatile', 'initialization-on-demand holder idiom', 'enum singleton', 'problems with reflection, serialization and testing'],
   'Should show at least one correct thread-safe approach and mention a pitfall.'),

  (3, 'Debugging NullPointerException', 'hard',
   'A NullPointerException appears in production logs but you cannot reproduce it locally. How do you investigate and prevent it?',
   array['read the stack trace to find the exact line', 'identify which reference is null', 'add logging and check input data', 'reproduce with production-like data', 'defensive checks, Objects.requireNonNull and Optional', 'unit tests for the failing path', 'helpful NullPointerException messages in newer Java'],
   'Should show a systematic approach, not only adding a null check. Strong answers address the root cause and add a test.'),

  (3, 'Debugging: Integer Cache', 'hard',
   'What will this code print? Integer a = 127, b = 127; Integer c = 128, d = 128; System.out.println(a == b); System.out.println(c == d); Explain why, and how you would compare them correctly.',
   array['prints true then false', 'Integer caches values from -128 to 127', '== compares references for wrapper objects', 'values outside the cache create separate objects', 'use equals() or compare unboxed values'],
   'Must give the correct output and the cache explanation, and recommend equals().'),

  (3, 'Performance Troubleshooting', 'hard',
   'A Java web service becomes slow under heavy load. How would you find and fix the bottleneck?',
   array['measure first with monitoring and profiling', 'thread dumps and CPU profiling', 'garbage collection logs', 'slow database queries and the N+1 problem', 'connection pool sizing', 'caching and batching', 'load testing to confirm the fix'],
   'Should start with measurement and cover several layers. A weak answer jumps to guessing or rewriting code.'),

  (3, 'Dependency Injection', 'hard',
   'What is dependency injection and why is it used? How does a framework like Spring implement it?',
   array['inversion of control', 'classes receive dependencies instead of creating them', 'constructor injection is preferred', 'loose coupling and easier testing with mocks', 'Spring container manages beans', 'annotations such as @Component and @Autowired'],
   'Should explain the idea and the benefits, with a framework example. Bonus for preferring constructor injection.'),

  (3, 'Problem Solving: Linked List Cycle', 'hard',
   'How would you detect a cycle in a singly linked list? Compare at least two approaches and their space complexity.',
   array['HashSet of visited nodes, O(n) time and O(n) space', 'Floyd slow and fast pointers', 'O(n) time and O(1) space', 'fast pointer meets slow pointer if a cycle exists', 'how to find the start of the cycle'],
   'Should give both approaches with complexities. Strong answers explain why the fast and slow pointers meet.'),

  (3, 'Iterators and Concurrent Modification', 'hard',
   'What is ConcurrentModificationException? What is the difference between fail-fast and fail-safe iterators, and how do you safely remove items while iterating?',
   array['modifying a collection during iteration', 'fail-fast iterators detect structural changes', 'fail-safe collections such as CopyOnWriteArrayList', 'use Iterator.remove()', 'removeIf', 'collect items to remove and delete afterwards'],
   'Should explain the cause and give at least two safe ways to remove items.'),

  (3, 'Project Discussion', 'hard',
   'Tell me about a Java project you built. What was the hardest technical problem, how did you solve it, and what would you improve?',
   array['clear description of the project and your role', 'a specific technical challenge', 'reasoning behind the solution', 'technologies chosen and why', 'result or outcome', 'honest reflection and lessons learned'],
   'This is a behavioural and technical question. Reward specific, honest detail. A vague answer without a concrete problem should score low.')
) as v(round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'java';