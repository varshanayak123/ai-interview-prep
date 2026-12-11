-- 1) Add the language (does nothing if it already exists)
insert into public.languages (name, slug, description, sort_order, is_active)
values ('C#', 'csharp', 'OOP, LINQ, async programming, .NET fundamentals', 8, true)
on conflict (slug) do nothing;

-- 2) Add the 45 questions
insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, v.round, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  -- ============ ROUND 1: FUNDAMENTALS ============
  (1, 'C# and the .NET Platform', 'easy',
   'What is C# and how does it relate to .NET? Explain the CLR, IL (intermediate language) and JIT compilation, and how a C# program goes from source code to a running application.',
   array['C# is a modern, statically typed, object-oriented language', '.NET is the platform with runtime and class libraries', 'compiler produces IL in an assembly', 'CLR runs the code and manages memory', 'JIT compiles IL to machine code at run time', 'modern .NET is cross-platform, .NET Framework is Windows-only'],
   'Should explain the compile-to-IL then JIT flow and the role of the CLR.'),

  (1, 'Value and Reference Types', 'easy',
   'What is the difference between value types and reference types in C#? Give examples of each and explain what happens when you assign or pass them to a method.',
   array['value types: int, double, bool, struct, enum', 'reference types: class, string, array, delegate', 'assignment of a value type copies the value', 'assignment of a reference type copies the reference', 'two variables can point to the same object', 'passing by value copies the reference for reference types'],
   'Must explain copy semantics for both kinds with an example.'),

  (1, 'Variables and Types', 'easy',
   'Explain the built-in types in C#, the var keyword, and the difference between const and readonly. What are default values?',
   array['int, long, double, decimal, bool, char, string', 'decimal is suited for money', 'var infers the type at compile time and is still statically typed', 'const is a compile-time constant', 'readonly can be set in the constructor', 'default values such as 0, false and null'],
   'Should explain var as inference, not dynamic typing, and distinguish const from readonly.'),

  (1, 'Strings', 'easy',
   'Are strings mutable in C#? Explain string interpolation, StringBuilder and when you would use it, and the difference between == and Equals for strings.',
   array['strings are immutable', 'every modification creates a new string', 'interpolation with a dollar sign prefix', 'StringBuilder for many concatenations in loops', 'string == compares values', 'string.Equals allows culture or case options'],
   'Should state immutability and give a sensible use for StringBuilder.'),

  (1, 'Control Flow', 'easy',
   'Compare if-else, switch statements and switch expressions in C#. Explain the loops for, foreach, while and do-while and when to use each.',
   array['if-else for conditions and ranges', 'switch for discrete values and pattern matching', 'switch expressions return a value with arrow syntax', 'for when an index is needed', 'foreach to iterate collections', 'while and do-while for condition-driven repetition', 'break and continue'],
   'Should compare the constructs and mention switch expressions.'),

  (1, 'Arrays and Lists', 'easy',
   'What is the difference between an array and a List<T>? How do Length and Count differ, and when would you use a Dictionary?',
   array['arrays have a fixed size', 'List<T> grows dynamically', 'Length for arrays and Count for collections', 'zero-based indexing and IndexOutOfRangeException', 'Dictionary<TKey, TValue> gives fast lookups by key', 'keys must be unique'],
   'Should compare fixed and dynamic sizes and give a use case for a dictionary.'),

  (1, 'Methods and Parameters', 'medium',
   'Explain method parameters in C#: passing by value, ref, out and in, params, optional parameters and named arguments. What is method overloading?',
   array['by value copies the argument', 'ref passes a reference to the variable and requires initialization', 'out must be assigned inside the method', 'in passes read-only by reference', 'params accepts a variable number of arguments', 'optional and named arguments', 'overloading uses different parameter lists'],
   'Should explain ref versus out and give a clear description of overloading.'),

  (1, 'Classes and Constructors', 'easy',
   'What is a class and an object? Explain fields, constructors, constructor chaining with this(...), and object initializers.',
   array['class is a blueprint, an object is an instance', 'fields store state', 'constructor initializes the object', 'multiple constructors through overloading', 'this(...) calls another constructor', 'object initializers set properties at creation', 'a default constructor exists only if none is written'],
   'Should explain classes versus objects and constructor chaining.'),

  (1, 'Properties', 'easy',
   'What are properties in C#? Explain auto-properties, read-only and init-only properties, and why properties are preferred over public fields.',
   array['properties wrap fields with get and set accessors', 'auto-properties generate the backing field', 'private set or no setter gives read-only access', 'init allows setting only during object creation', 'encapsulation allows validation later', 'expression-bodied members'],
   'Should explain accessors and why properties beat public fields.'),

  (1, 'Access Modifiers', 'easy',
   'Explain public, private, protected, internal, protected internal and private protected in C#. What is the default access for class members?',
   array['public is accessible everywhere', 'private is accessible only inside the type', 'protected allows derived classes', 'internal limits access to the same assembly', 'protected internal is protected or internal', 'private protected is protected and in the same assembly', 'default for members is private'],
   'Should explain all main modifiers correctly, especially internal.'),

  (1, 'static Members', 'medium',
   'What does static mean in C#? Explain static fields, static methods, static classes and static constructors, and when static is a good or a bad choice.',
   array['static members belong to the type, not an instance', 'shared across all instances', 'static classes cannot be instantiated', 'static constructor runs once before first use', 'static state hurts testing and thread safety', 'good for pure utility methods'],
   'Should explain what static means and name testability or shared state as a drawback.'),

  (1, 'Null Handling', 'medium',
   'How do you deal with null in C#? Explain nullable value types, the ?. and ?? operators, and nullable reference types.',
   array['int? is a nullable value type', 'HasValue and Value', 'null-conditional operator ?. short circuits', 'null-coalescing operator ?? provides a default', '??= assigns when null', 'nullable reference types give compile-time warnings', 'NullReferenceException'],
   'Should explain both nullable kinds and the two operators.'),

  (1, 'Enums', 'easy',
   'What is an enum in C#? Show how you would use one in a switch expression, and explain what [Flags] is for.',
   array['named integral constants', 'underlying type defaults to int', 'improves readability over magic numbers', 'switch expression maps each value', 'Flags allows combining values with bitwise OR', 'Enum.TryParse converts text safely'],
   'Should explain enums and mention Flags as a combination mechanism.'),

  (1, 'Basic Exception Handling', 'easy',
   'How does exception handling work in C#? Explain try, catch, finally and throw, and the difference between throw and throw ex.',
   array['try holds code that may fail', 'catch handles specific exception types', 'finally always runs for cleanup', 'throw rethrows and keeps the original stack trace', 'throw ex resets the stack trace', 'catch the most specific exception first'],
   'Must explain throw versus throw ex and catch ordering.'),

  (1, 'Type Conversion', 'medium',
   'How do you convert between types in C#? Compare implicit and explicit casts, Convert, Parse, TryParse, and the is and as operators.',
   array['implicit conversion when no data is lost', 'explicit cast may lose data or throw', 'Parse throws on bad input', 'TryParse returns false instead of throwing', 'Convert class handles many conversions', 'as returns null on failure', 'is checks the type and supports pattern matching'],
   'Should compare Parse with TryParse and explain is versus as.'),

  -- ============ ROUND 2: INTERMEDIATE ============
  (2, 'OOP Principles', 'medium',
   'Explain the four pillars of object-oriented programming and show how each one is supported in C#.',
   array['encapsulation with access modifiers and properties', 'inheritance with a single base class', 'polymorphism through virtual and override and interfaces', 'abstraction with abstract classes and interfaces', 'composition as an alternative to inheritance'],
   'Should name all four pillars and tie each to C# features.'),

  (2, 'Virtual, Override and New', 'hard',
   'Explain virtual, override, new (method hiding), sealed and abstract. What is the difference between overriding and hiding a method?',
   array['virtual allows a method to be overridden', 'override replaces the base implementation and enables runtime polymorphism', 'new hides the base method, resolved by the compile-time type', 'sealed prevents further overriding or inheritance', 'abstract methods have no body and force implementation', 'calling through a base reference shows the difference'],
   'Must explain the behavioral difference between override and new with a base reference.'),

  (2, 'Interfaces vs Abstract Classes', 'medium',
   'Compare interfaces and abstract classes in C#. When would you choose each, and what are default interface methods?',
   array['a class inherits one class but implements many interfaces', 'abstract classes can hold state and shared code', 'interfaces define contracts', 'default interface methods since C# 8', 'interfaces make mocking and dependency injection easier', 'choose by is-a versus can-do'],
   'Should compare both and give a rule for choosing.'),

  (2, 'Generics', 'medium',
   'What are generics in C# and why are they useful? Explain generic constraints such as where T : class, new() and an interface constraint.',
   array['type parameters give reusable and type-safe code', 'avoids boxing and casting', 'List<T> and Dictionary<TKey, TValue>', 'constraints limit the allowed type arguments', 'where T : class, struct, new(), or an interface', 'generic methods and interfaces'],
   'Should explain the benefit and give at least two kinds of constraints.'),

  (2, 'Collections', 'medium',
   'Compare List<T>, Dictionary<TKey, TValue>, HashSet<T>, Queue<T> and Stack<T>. How do IEnumerable, ICollection and IList differ?',
   array['List for ordered items with index access', 'Dictionary for key lookups', 'HashSet for unique items and fast membership', 'Queue is first in first out and Stack is last in first out', 'IEnumerable supports iteration only', 'ICollection adds Count and modification', 'IList adds index access'],
   'Should compare the collections by use case and explain the interface hierarchy.'),

  (2, 'LINQ', 'medium',
   'What is LINQ? Explain query syntax versus method syntax, deferred execution, and the difference between First, FirstOrDefault, Single and SingleOrDefault.',
   array['language integrated query over collections and databases', 'Where, Select, OrderBy, GroupBy, Join', 'deferred execution runs when enumerated', 'ToList or ToArray forces execution', 'First throws if empty, FirstOrDefault returns default', 'Single expects exactly one match', 'multiple enumeration can repeat work'],
   'Should explain deferred execution and the differences between the element operators.'),

  (2, 'Delegates and Events', 'medium',
   'What is a delegate? Explain Action, Func and Predicate, lambda expressions, and how events build on delegates.',
   array['delegate is a type-safe reference to a method', 'Action returns nothing, Func returns a value, Predicate returns bool', 'lambdas create inline delegates', 'multicast delegates call several methods', 'event restricts invocation to the declaring class', 'subscribe with += and unsubscribe with -=', 'forgetting to unsubscribe can leak memory'],
   'Should explain delegates, the built-in generic delegates and events with the leak risk.'),

  (2, 'async and await Basics', 'medium',
   'What do async and await do in C#? Explain Task and Task<T>, how async differs from creating threads, and how to run several tasks in parallel.',
   array['async methods return Task or Task<T>', 'await frees the thread while waiting for I/O', 'async is about not blocking, not about creating threads', 'Task.WhenAll awaits several tasks together', 'avoid .Result and .Wait() because of blocking and deadlocks', 'async void only for event handlers', 'exceptions surface when awaiting'],
   'Should explain non-blocking waiting and the use of WhenAll, and warn against blocking calls.'),

  (2, 'IDisposable and using', 'medium',
   'What is IDisposable and the using statement? How does garbage collection relate to releasing resources such as files and database connections?',
   array['the garbage collector frees memory, not unmanaged resources promptly', 'IDisposable.Dispose releases resources deterministically', 'using calls Dispose even if an exception occurs', 'using declarations since C# 8', 'finalizers are a safety net, not a plan', 'implement the dispose pattern for unmanaged resources'],
   'Should distinguish memory management from resource cleanup and explain using.'),

  (2, 'Equality and GetHashCode', 'hard',
   'How does equality work for reference types and value types in C#? Why must you override GetHashCode when you override Equals, and how do records help?',
   array['reference types compare references by default', 'structs compare by value using reflection by default', 'Equals and == can be overridden', 'equal objects must return equal hash codes', 'broken hash codes break Dictionary and HashSet', 'records provide value-based equality automatically', 'HashCode.Combine helps'],
   'Must explain the Equals and GetHashCode contract and its effect on hash-based collections.'),

  (2, 'Records and Structs', 'medium',
   'What are records in C#? Compare records, classes and structs, and explain with expressions and immutability.',
   array['records give value-based equality and concise syntax', 'positional records generate properties', 'with expression copies an object with changes', 'records are immutable by convention with init properties', 'struct is a value type, record struct combines both', 'choose structs for small, short-lived, immutable values'],
   'Should compare the three kinds and explain with expressions.'),

  (2, 'Extension Methods and Partial Classes', 'medium',
   'What is an extension method? How is it written, and what are partial classes and methods used for?',
   array['static method in a static class with this on the first parameter', 'appears as an instance method', 'does not change the original type', 'LINQ is built from extension methods', 'partial classes split a class across files', 'used with generated code', 'extension methods are resolved at compile time'],
   'Should show the syntax and the main use of each feature.'),

  (2, 'Custom Exceptions and Filters', 'medium',
   'When and how do you create custom exceptions in C#? Explain exception filters (when) and why catching Exception everywhere is a bad habit.',
   array['derive from Exception with meaningful names', 'add the standard constructors', 'carry extra data in properties', 'catch only what you can handle', 'exception filter: catch (X ex) when (condition)', 'log and rethrow at boundaries', 'exceptions are for exceptional cases, not normal flow'],
   'Should show how to define a custom exception and give sensible catching guidance.'),

  (2, 'Iterators and yield return', 'hard',
   'What does yield return do? Explain lazy iteration with IEnumerable<T>, and give an example where it saves memory.',
   array['compiler generates an iterator state machine', 'values are produced one at a time on demand', 'IEnumerable<T> and foreach consume it', 'deferred execution means the code runs when enumerated', 'useful for large or infinite sequences and file lines', 'enumerating twice runs the code twice'],
   'Should explain lazy production and the memory benefit with an example.'),

  (2, 'Problem Solving: Word Frequency', 'medium',
   'Given a text, how would you count how many times each word appears and list the top three? Show an approach with a Dictionary and one with LINQ.',
   array['split the text into words and normalize case', 'Dictionary<string, int> with TryGetValue or CollectionsMarshal', 'LINQ GroupBy and Count', 'OrderByDescending and Take(3)', 'handle punctuation and empty entries', 'time complexity roughly O(n) for counting'],
   'Should give both approaches and handle normalization.'),

  -- ============ ROUND 3: ADVANCED / JOB ============
  (3, 'Garbage Collection', 'hard',
   'How does garbage collection work in .NET? Explain generations 0, 1 and 2, the large object heap, finalizers, and how memory leaks still happen in managed code.',
   array['generational collection assumes most objects die young', 'gen 0, gen 1 and gen 2', 'large object heap for big allocations', 'finalizers delay collection and should be avoided', 'leaks from static references, event handlers and caches', 'tools such as dotnet-gcdump and memory profilers', 'GC.Collect should rarely be called manually'],
   'Should describe generations and give realistic leak causes with a diagnosis approach.'),

  (3, 'async Pitfalls', 'hard',
   'What are common async and await pitfalls in C#? Discuss deadlocks from blocking calls, async void, ConfigureAwait, cancellation tokens, and fire-and-forget tasks.',
   array['blocking with .Result or .Wait can deadlock with a synchronization context', 'async void cannot be awaited and its exceptions can crash the process', 'ConfigureAwait(false) in library code', 'pass CancellationToken through the call chain', 'fire-and-forget loses exceptions', 'avoid wrapping sync code in Task.Run on servers without reason', 'state machine allocations'],
   'Should explain the deadlock cause and give practical rules including cancellation.'),

  (3, 'Thread Safety', 'hard',
   'How do you protect shared data in multithreaded C# code? Compare lock, Monitor, SemaphoreSlim, Interlocked and concurrent collections, and explain how deadlocks happen.',
   array['race condition from unsynchronized shared state', 'lock gives mutual exclusion on a private object', 'do not lock on this or on public objects', 'SemaphoreSlim supports async waiting', 'Interlocked for atomic counters', 'ConcurrentDictionary and other concurrent collections', 'deadlock from inconsistent lock order', 'prefer immutability'],
   'Should compare the tools and explain a deadlock scenario with prevention.'),

  (3, 'Task, Thread and Parallelism', 'hard',
   'Explain the difference between Thread, ThreadPool, Task and Parallel.ForEach. How do you choose between I/O-bound and CPU-bound approaches?',
   array['Thread is a dedicated OS thread', 'ThreadPool reuses threads for short work', 'Task represents an asynchronous operation', 'Parallel.ForEach spreads CPU-bound work over cores', 'I/O-bound work should use async and await', 'CPU-bound work can use Task.Run or Parallel', 'thread pool starvation from blocking'],
   'Should classify workloads and recommend the right tool for each.'),

  (3, 'Dependency Injection in ASP.NET Core', 'hard',
   'How does dependency injection work in ASP.NET Core? Explain transient, scoped and singleton lifetimes, constructor injection, and the captive dependency problem.',
   array['services registered in the IServiceCollection', 'built-in container resolves dependencies', 'transient: new instance each time', 'scoped: one per request', 'singleton: one for the application', 'a singleton holding a scoped service is a captive dependency', 'program to interfaces for testability'],
   'Must explain the three lifetimes and the captive dependency bug.'),

  (3, 'ASP.NET Core Request Pipeline', 'hard',
   'Describe how an HTTP request flows through an ASP.NET Core application. Cover middleware order, routing, controllers or minimal APIs, model binding, validation and filters.',
   array['middleware forms a pipeline in registration order', 'authentication before authorization', 'routing matches an endpoint', 'model binding maps request data to parameters', 'validation with data annotations', 'filters run around actions', 'exception handling middleware and consistent error responses'],
   'Should describe the pipeline in order and explain why middleware order matters.'),

  (3, 'Entity Framework Core', 'hard',
   'How does Entity Framework Core work? Explain DbContext, change tracking, AsNoTracking, loading related data, migrations and how you avoid N+1 queries and slow queries.',
   array['DbContext is a unit of work and tracks entities', 'SaveChanges writes tracked changes in a transaction', 'AsNoTracking speeds up read-only queries', 'Include and projection with Select load related data', 'N+1 appears with lazy loading in loops', 'migrations evolve the schema', 'inspect generated SQL and add indexes'],
   'Should explain tracking and give concrete ways to avoid N+1 and slow queries.'),

  (3, 'SOLID Principles', 'hard',
   'Explain the SOLID principles with C# examples. Which one do developers most often break, and what does that cost?',
   array['single responsibility', 'open and closed', 'Liskov substitution', 'interface segregation', 'dependency inversion', 'large classes and tight coupling hurt testing and change', 'apply pragmatically, not dogmatically'],
   'Should explain all five briefly with at least one concrete example and a realistic discussion of trade-offs.'),

  (3, 'Performance and Allocations', 'hard',
   'How would you reduce allocations and improve performance in a hot code path in C#? Discuss Span<T>, struct versus class, StringBuilder, ArrayPool, and how you measure.',
   array['measure first with a profiler or BenchmarkDotNet', 'allocations cause garbage collection pressure', 'Span<T> and Memory<T> slice without copying', 'StringBuilder for string building', 'ArrayPool<T> reuses buffers', 'avoid boxing and unnecessary LINQ in hot paths', 'avoid premature optimization'],
   'Should start with measurement and give several concrete techniques.'),

  (3, 'Modern C# Features', 'hard',
   'Which modern C# features do you use to write safer, shorter code? Discuss nullable reference types, pattern matching, records, init-only properties, switch expressions and primary constructors.',
   array['nullable reference types find null bugs at compile time', 'pattern matching with is, switch and property patterns', 'records for immutable data', 'init-only setters', 'switch expressions', 'primary constructors reduce boilerplate', 'top-level statements and global usings'],
   'Should explain several features with realistic benefits.'),

  (3, 'Debugging: Closure in a Loop', 'hard',
   'What does this code print and why? A list of Action delegates is filled in a for loop (int i = 0; i < 3; i++) where each action writes i, and then all actions are called. How does a foreach loop differ, and how do you fix it?',
   array['prints 3 three times', 'the lambda captures the variable i, not its value', 'the loop ends with i equal to 3 before the actions run', 'fix by copying i into a local variable inside the loop', 'foreach creates a new variable per iteration since C# 5', 'closures capture variables by reference'],
   'Must give the correct output and explain variable capture, with a fix.'),

  (3, 'Authentication and Authorization', 'hard',
   'How would you secure an ASP.NET Core API? Explain authentication versus authorization, JWT bearer tokens or cookies, claims and policies, password storage, HTTPS and CORS.',
   array['authentication proves identity, authorization decides access', 'JWT bearer tokens for APIs, cookies for browser apps', 'claims and roles', 'policy-based authorization', 'hash passwords with a slow algorithm, never store plain text', 'keep secrets out of source code', 'HTTPS, short token lifetimes and CORS restrictions'],
   'Should separate authentication from authorization and cover token handling and password storage.'),

  (3, 'Testing', 'hard',
   'How do you test C# applications? Explain unit tests with xUnit or NUnit, mocking dependencies, integration tests with WebApplicationFactory, and what makes code testable.',
   array['arrange, act, assert', 'mock interfaces with a library such as Moq or NSubstitute', 'avoid static state and new inside business logic', 'dependency injection enables substitution', 'integration tests host the app in memory', 'test edge cases and failure paths', 'balance unit and integration tests'],
   'Should connect testability with dependency injection and cover both unit and integration tests.'),

  (3, 'Production Troubleshooting', 'hard',
   'A .NET service is slow or uses too much memory in production. How would you investigate, and which tools and metrics would you use?',
   array['start with logs, metrics and traces', 'dotnet-counters, dotnet-trace and dotnet-dump', 'check thread pool starvation, GC activity and CPU', 'inspect slow database queries and external calls', 'compare against recent deployments', 'reproduce with load testing', 'add caching or fix queries, then verify'],
   'Should show a systematic approach with named tools and verification.'),

  (3, 'Project Discussion', 'hard',
   'Tell me about a C# or .NET project you built. What was the hardest technical problem, how did you solve it, and what would you improve?',
   array['clear description of the project and your role', 'a specific technical challenge', 'reasoning behind the solution', 'frameworks and tools chosen and why', 'result or outcome', 'honest reflection and lessons learned'],
   'This is a behavioural and technical question. Reward specific, honest detail. A vague answer without a concrete problem should score low.')
) as v(round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'csharp';