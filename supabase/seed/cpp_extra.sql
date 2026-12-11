insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, v.round, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  -- ============ ROUND 1: FUNDAMENTALS ============
  (1, 'Declarations, Definitions and Headers', 'easy',
   'What is the difference between a declaration and a definition in C++? Explain header files, include guards or pragma once, and the One Definition Rule.',
   array['a declaration introduces a name, a definition provides the entity', 'headers hold declarations and inline or template definitions', 'include guards or #pragma once prevent double inclusion', 'the One Definition Rule forbids multiple definitions across translation units', 'defining non-inline variables in headers causes linker errors', 'source files contain the definitions'],
   'Should distinguish declaration from definition and explain the role of guards and the ODR.'),

  (1, 'Initialization Syntax', 'medium',
   'What are the different ways to initialize a variable in C++? Explain brace initialization, narrowing conversions, default initialization and why uninitialized locals are dangerous.',
   array['brace initialization works for most types and prevents narrowing', 'narrowing such as int x{3.5} is an error with braces', 'copy initialization uses = and direct initialization uses parentheses', 'default initialization leaves built-in locals uninitialized', 'value initialization with empty braces zeroes built-in types', 'reading an uninitialized variable is undefined behavior', 'the most vexing parse with parentheses'],
   'Should compare the syntaxes and explain narrowing and uninitialized variables.'),

  (1, 'enum vs enum class', 'medium',
   'What is the difference between a plain enum and enum class in C++? Why is enum class preferred?',
   array['plain enum names leak into the enclosing scope', 'plain enum converts implicitly to int', 'enum class is scoped and needs the enum name prefix', 'no implicit conversion to int', 'you can choose the underlying type such as enum class Color : uint8_t', 'prevents name clashes and accidental comparisons'],
   'Should explain scoping and implicit conversion differences.'),

  (1, 'Range-based for and Structured Bindings', 'medium',
   'How do range-based for loops and structured bindings work? Explain when to use auto, auto& and const auto& in the loop variable.',
   array['for (auto x : v) copies each element', 'for (auto& x : v) allows modification', 'for (const auto& x : v) avoids copies for large objects', 'works for containers, arrays and anything with begin and end', 'structured bindings such as for (const auto& [key, value] : map)', 'do not change the container structure inside the loop'],
   'Should explain the three loop variable forms and structured bindings.'),

  (1, 'Returning from Functions', 'medium',
   'What are the risks of returning references or pointers to local variables? Explain return value optimization and why returning by value is usually fine.',
   array['returning a reference or pointer to a local variable is undefined behavior', 'the local object is destroyed when the function ends', 'returning by value is usually efficient', 'return value optimization and guaranteed copy elision', 'move semantics for returned objects', 'returning a reference to a member or parameter is fine if the object outlives the call'],
   'Must explain the dangling reference risk and why return by value is cheap.'),

  (1, 'nullptr', 'easy',
   'What is nullptr, and why is it better than NULL or 0 in C++?',
   array['nullptr has its own type, std::nullptr_t', 'NULL is usually 0 and converts to an integer', 'overload resolution between int and pointer overloads', 'f(NULL) can call the int overload', 'nullptr converts to any pointer type but not to an integer', 'clearer and safer in templates'],
   'Should explain the overload problem that nullptr solves.'),

  (1, 'Storage Duration and Lifetime', 'medium',
   'Explain automatic, static, dynamic and thread storage duration in C++. When are objects constructed and destroyed in each case?',
   array['automatic objects are destroyed at the end of their scope', 'static objects live for the whole program, and function-local statics are constructed on first use', 'dynamic objects live until delete', 'thread_local objects live per thread', 'globals are initialized before main, in an unspecified order across files', 'the static initialization order fiasco', 'function-local statics are initialized thread-safely'],
   'Should cover all four durations and mention the initialization order problem.'),

  (1, 'Type Casts', 'medium',
   'Compare static_cast, dynamic_cast, const_cast, reinterpret_cast and C-style casts. When is each appropriate, and why are C-style casts discouraged?',
   array['static_cast for well-defined conversions checked at compile time', 'dynamic_cast for safe downcasting with polymorphic types', 'const_cast adds or removes const and is rarely needed', 'reinterpret_cast reinterprets bits and is dangerous', 'C-style casts can silently do any of these', 'named casts are searchable and show intent'],
   'Should distinguish all four named casts and explain the problem with C-style casts.'),

  (1, 'friend', 'medium',
   'What does friend do in C++? Give examples of friend functions and classes, and discuss how it affects encapsulation.',
   array['friend grants access to private and protected members', 'friend functions and friend classes', 'friendship is not inherited and not transitive', 'common use: operator<< for streams', 'breaks encapsulation when overused', 'a friend function is not a member'],
   'Should explain what friend grants and give a realistic example with a balanced view.'),

  (1, 'string_view', 'medium',
   'What is std::string_view and why was it added? Explain its benefits and the lifetime risk of dangling views.',
   array['a non-owning view of a contiguous character sequence', 'cheap to pass, with no allocation or copy', 'accepts std::string, string literals and char arrays', 'the underlying data must outlive the view', 'not guaranteed to be null-terminated', 'dangling views from temporaries are a common bug', 'prefer it for read-only function parameters'],
   'Should explain the benefit and the dangling risk.'),

  (1, 'pair and tuple', 'easy',
   'What are std::pair and std::tuple? Show how structured bindings and std::tie make them convenient, and when a small struct is a better choice.',
   array['pair holds two values, tuple holds any number', 'std::make_pair and std::make_tuple', 'access with first and second or std::get', 'structured bindings give readable names', 'std::tie unpacks into existing variables', 'a small struct with named fields is clearer for long-lived data', 'pairs appear when iterating a map'],
   'Should explain both types and when a struct is better.'),

  (1, 'Input Validation with cin', 'medium',
   'What happens when cin fails to read a number? Explain stream state flags, clear and ignore, and how you would robustly read integers from user input.',
   array['a failed extraction sets failbit', 'later reads fail until the state is cleared', 'cin.clear resets the state', 'cin.ignore discards the bad input', 'check the stream in a condition such as while (!(cin >> x))', 'alternatively read a line with getline and parse it', 'handle end of input'],
   'Should explain the failure state and a correct recovery approach.'),

  (1, 'File Streams', 'easy',
   'How do you read and write files in C++ with ifstream and ofstream? Explain checking that the file opened, reading line by line, and the RAII closing.',
   array['ifstream reads and ofstream writes', 'check is_open or the stream state after opening', 'read lines with std::getline', 'the destructor closes the file automatically (RAII)', 'open modes such as std::ios::app and std::ios::binary', 'handle read and write errors', 'avoid testing eof in the loop condition'],
   'Should show opening, checking, reading and automatic closing.'),

  (1, 'Temporaries and Destruction Order', 'hard',
   'Explain temporary objects and the order in which local objects are destroyed at the end of a scope. What does lifetime extension of a temporary bound to a const reference mean?',
   array['a temporary lives until the end of the full expression', 'binding a temporary to a const reference extends its lifetime', 'local objects are destroyed in reverse order of construction', 'members are destroyed in reverse order of declaration', 'dangling references to temporaries are a common bug', 'destructors run during stack unwinding'],
   'Should explain destruction order and lifetime extension correctly.'),

  (1, 'Compiler Flags and Build Tools', 'easy',
   'Which compiler flags and build tools do you use for C++? Discuss -Wall -Wextra, optimization levels, debug versus release builds, and the roles of make and CMake.',
   array['g++ or clang++ compile and link', '-Wall -Wextra and -Wpedantic enable warnings', '-std=c++17 or -std=c++20 selects the standard', '-O0 for debugging, -O2 or -O3 for release, and -g adds debug symbols', 'make runs build rules', 'CMake generates build files for many platforms', 'sanitizers with -fsanitize'],
   'Should name concrete flags and explain what make and CMake do.'),

  -- ============ ROUND 2: INTERMEDIATE ============
  (2, 'Class Templates and Specialization', 'hard',
   'How do class templates work? Explain full and partial specialization, template parameters with default values, and why template code usually lives in headers.',
   array['template<typename T> class Box', 'instantiated when used with concrete types', 'full specialization provides a different implementation for one type', 'partial specialization for a family of types', 'default template arguments', 'definitions are usually placed in headers', 'member functions are instantiated only when used'],
   'Should explain instantiation and both kinds of specialization.'),

  (2, 'Inheritance vs Composition', 'medium',
   'When should you prefer composition over inheritance in C++? Give examples of the is-a and has-a relationships and the problems of deep hierarchies.',
   array['inheritance models is-a', 'composition models has-a', 'prefer composition for flexibility and looser coupling', 'deep hierarchies are fragile and hard to change', 'inheriting only to reuse code is a smell', 'composition allows replacing behavior at run time', 'use inheritance for true substitutability (Liskov)'],
   'Should give a reasoned preference with examples.'),

  (2, 'Pimpl and Interface Design', 'hard',
   'What is the pimpl idiom? Explain how it reduces compile-time dependencies and hides implementation details, and what it costs.',
   array['the public class holds a pointer to a private implementation class', 'the implementation is forward-declared in the header and defined in the source file', 'changes to the implementation do not force clients to recompile', 'hides private details and third-party headers', 'costs an extra allocation and indirection', 'use unique_ptr and define the destructor in the source file', 'helps keep a stable ABI'],
   'Should explain the structure, the benefit and the cost.'),

  (2, 'Custom Comparators', 'medium',
   'How do you sort or store objects with a custom ordering in C++? Explain comparators for std::sort and std::set, and what strict weak ordering means and why violating it is dangerous.',
   array['std::sort accepts a comparison function or lambda', 'std::set and std::map accept a comparator type', 'strict weak ordering: irreflexive, asymmetric and transitive', 'comparators must return false for equal elements', 'using <= breaks the rules and can crash or loop', 'sort by several fields with std::tie', 'std::stable_sort keeps the order of equal elements'],
   'Should show a comparator and explain strict weak ordering with the <= pitfall.'),

  (2, 'optional, variant and any', 'medium',
   'What are std::optional, std::variant and std::any? Give a use case for each and explain how you access the contained value safely, for example with std::visit.',
   array['optional holds a value or nothing', 'variant holds exactly one of several types', 'any holds a value of any copyable type', 'optional replaces sentinel values and nullable pointers', 'access optional with has_value, value or operator*', 'access variant with std::get, std::get_if or std::visit', 'any needs any_cast and loses static type safety'],
   'Should explain all three and safe access for at least optional and variant.'),

  (2, 'stringstream and Formatting', 'medium',
   'How do std::stringstream and std::ostringstream help with converting and building text? Compare them with std::to_string, std::stoi and std::format.',
   array['istringstream parses text, ostringstream builds text', 'stringstream does both', 'splitting a line into words with >>', 'std::to_string and std::stoi for simple conversions', 'stoi throws on invalid input', 'std::format in C++20 gives printf-like formatting with type safety', 'performance considerations of streams'],
   'Should compare the tools and give a realistic use for each.'),

  (2, 'Callbacks', 'medium',
   'Compare function pointers, functors, lambdas and std::function as callbacks in C++. What are the performance and flexibility trade-offs?',
   array['function pointers are simple and have no state', 'functors are objects with operator() and can keep state', 'lambdas are convenient and can capture variables', 'std::function is a type-erased wrapper that can hold any callable', 'std::function has some overhead and may allocate', 'templates with a callable parameter avoid the overhead', 'beware of capturing references that outlive their targets'],
   'Should compare all four and give the trade-offs.'),

  (2, 'Defaulted Comparisons and the Spaceship Operator', 'hard',
   'What is the three-way comparison operator <=> introduced in C++20? How does defaulting it simplify comparison operators for a class?',
   array['operator<=> returns a comparison category such as strong_ordering', 'the compiler rewrites <, >, <= and >= in terms of <=>', 'defaulting it generates memberwise comparison', 'a defaulted == is generated or can be defaulted separately', 'reduces boilerplate and mistakes', 'requires C++20'],
   'Should explain the operator and the benefit of defaulting it.'),

  (2, 'Container Adapters', 'easy',
   'What are stack, queue and priority_queue in C++? Which underlying containers do they use, and how do you create a min-heap with priority_queue?',
   array['they wrap an underlying container', 'stack defaults to deque, queue to deque and priority_queue to vector', 'stack is last in first out and queue is first in first out', 'priority_queue is a max-heap by default', 'a min-heap uses std::greater as the comparator', 'only top, push and pop style access, with no iteration', 'push and pop on a priority_queue are O(log n)'],
   'Should explain the adapters and show how to get a min-heap.'),

  (2, 'mutable and Logical Constness', 'hard',
   'What does the mutable keyword do? Give a realistic example such as a cache or a mutex inside a const member function and discuss thread-safety implications.',
   array['mutable members can be modified in const member functions', 'logical constness: the visible state does not change', 'examples: caches, lazy computation and mutexes', 'const member functions may be called concurrently, so mutable state needs synchronization', 'do not use mutable to bypass design problems', 'also used for lambdas that modify copied captures'],
   'Should give a realistic example and mention thread safety.'),

  (2, 'dynamic_cast and RTTI', 'medium',
   'What is runtime type information (RTTI)? Explain dynamic_cast and typeid, what they require from a class, and why frequent downcasting suggests a design problem.',
   array['dynamic_cast works with polymorphic types that have a virtual function', 'it returns nullptr for pointers or throws bad_cast for references', 'typeid gives type information at run time', 'RTTI can be disabled with compiler flags', 'frequent downcasts suggest a missing virtual function or the need for a visitor', 'the cost of RTTI is small but not zero'],
   'Should explain both tools and the design smell.'),

  (2, 'Concepts', 'hard',
   'What are C++20 concepts? Show how a concept constrains a template, and how that improves error messages compared with unconstrained templates.',
   array['a concept is a named set of requirements on template arguments', 'requires expressions and constraints', 'standard concepts such as std::integral and std::sortable', 'applied with requires clauses or in place of typename', 'much clearer error messages than unconstrained templates', 'overloads can be selected by constraints', 'a C++20 feature'],
   'Should show a constrained template and explain the benefit.'),

  (2, 'Problem Solving: Reverse Words', 'medium',
   'How would you reverse the order of words in a string in C++? Describe approaches with a stringstream and in place, and the complexity.',
   array['split the string into words with a stringstream or a manual scan', 'reverse the order of the words and join with a single space', 'in place approach: reverse the whole string, then reverse each word', 'O(n) time', 'handle leading, trailing and multiple spaces', 'empty string edge case'],
   'Should give two approaches with complexity and edge cases.'),

  (2, 'Problem Solving: Two Sum', 'medium',
   'How would you find two numbers in a vector that add up to a target? Compare brute force with an unordered_map solution and state the complexities.',
   array['brute force checks every pair in O(n squared)', 'unordered_map stores seen values and their indexes', 'for each x look for target - x in the map', 'O(n) time and O(n) space', 'handle duplicates and using the same element twice', 'return indexes or values as required'],
   'Should give both approaches with correct complexities.'),

  (2, 'Problem Solving: Dynamic Array Class', 'hard',
   'How would you implement a simple dynamic array class (a mini vector) in C++? Describe memory management, the rule of five, growth strategy and exception safety.',
   array['manage raw memory with new[] and delete[] or an allocator', 'size, capacity and growth by doubling', 'copy constructor and copy assignment perform deep copies', 'move constructor and move assignment steal the buffer and are noexcept', 'the destructor frees memory', 'exception safety with the copy-and-swap idiom', 'provide operator[], push_back and iterators'],
   'Should cover memory ownership, the rule of five and growth.'),

  -- ============ ROUND 3: ADVANCED / JOB ============
  (3, 'Exception Safety Guarantees', 'hard',
   'Explain the exception safety guarantees in C++: basic, strong and nothrow. How do RAII, copy-and-swap and noexcept help you provide them?',
   array['basic guarantee: no leaks and invariants hold', 'strong guarantee: the operation succeeds or has no effect', 'nothrow guarantee: the operation never throws', 'RAII makes cleanup automatic', 'copy-and-swap gives a strong guarantee for assignment', 'noexcept on move operations lets containers use them safely', 'destructors must not throw'],
   'Should define the three guarantees and connect them to concrete techniques.'),

  (3, 'CRTP and Static Polymorphism', 'hard',
   'What is the Curiously Recurring Template Pattern (CRTP)? Compare static polymorphism with virtual functions and give a use case.',
   array['a class derives from a template instantiated with itself', 'the base calls derived functions with static_cast<Derived*>(this)', 'static polymorphism is resolved at compile time without virtual calls', 'enables inlining and avoids vtable overhead', 'use cases: mixins, instance counters and generating comparison operators', 'drawbacks: no run-time polymorphism and harder error messages'],
   'Should explain the pattern and compare it fairly with virtual dispatch.'),

  (3, 'Perfect Forwarding', 'hard',
   'What is perfect forwarding? Explain forwarding references (T&&), reference collapsing, std::forward, and why std::move and std::forward are different.',
   array['T&& in a deduced context is a forwarding (universal) reference', 'reference collapsing rules', 'std::forward preserves the value category of the argument', 'avoids unnecessary copies in wrappers and factories such as make_unique', 'std::move always casts to an rvalue, std::forward casts conditionally', 'variadic templates with forwarded arguments'],
   'Must distinguish std::move from std::forward and explain forwarding references.'),

  (3, 'Type Traits and if constexpr', 'hard',
   'How do type traits, if constexpr and SFINAE let you write code that adapts to the type at compile time? Compare them with C++20 concepts.',
   array['type_traits such as std::is_integral and std::is_same', 'if constexpr selects code at compile time', 'SFINAE disables overloads that do not compile', 'std::enable_if and std::void_t', 'concepts in C++20 are the modern alternative', 'compile-time computation reduces run-time cost'],
   'Should explain at least two techniques and compare them with concepts.'),

  (3, 'Atomics and Memory Order', 'hard',
   'What does std::atomic provide? Explain the memory orders relaxed, acquire, release and seq_cst, and when a data race is undefined behavior.',
   array['std::atomic gives indivisible operations', 'memory orders: relaxed, acquire, release, acq_rel and seq_cst', 'seq_cst is the default and the simplest', 'acquire and release synchronize between threads', 'relaxed is only for independent counters', 'a data race on a plain variable is undefined behavior', 'lock-free is not always faster'],
   'Should explain the orders at a practical level and the data race rule.'),

  (3, 'Custom Memory Management', 'hard',
   'When and how would you take control of memory allocation in C++? Discuss overloading operator new and delete, pool and arena allocators, std::pmr and the need to measure first.',
   array['overloading operator new and delete', 'pool or arena allocators speed up many small allocations', 'std::pmr polymorphic allocators', 'custom allocators for containers', 'alignment requirements', 'track allocations to find leaks', 'measure before introducing custom allocators'],
   'Should name realistic techniques and stress measuring before optimizing.'),

  (3, 'Cache Locality', 'hard',
   'Why can a std::vector be much faster than a std::list in practice, even when the algorithm looks equivalent? Explain CPU caches, locality, array of structs versus struct of arrays, and false sharing.',
   array['CPU caches make contiguous memory fast', 'std::vector is usually faster than std::list', 'array of structs versus struct of arrays', 'pointer chasing causes cache misses', 'false sharing between threads on one cache line', 'iteration order and prefetching', 'profile with perf or a similar tool'],
   'Should explain locality with at least two concrete consequences.'),

  (3, 'Name Mangling and extern C', 'hard',
   'What is name mangling in C++? Explain extern "C", how you call C libraries from C++, and what ODR and ABI problems can occur at link time.',
   array['C++ encodes function names with parameter types for overloading', 'extern "C" disables mangling for C linkage', 'needed to call C libraries from C++ and to export a C API', 'ABI differences between compilers and standard library versions', 'ODR violations cause hard-to-find bugs', 'inline functions and templates are exceptions to the one definition limit'],
   'Should explain mangling and extern "C" with a realistic use.'),

  (3, 'Futures and async', 'hard',
   'How do std::async, std::future, std::promise and std::packaged_task work? What are the pitfalls, and when is a thread pool a better choice?',
   array['std::async runs a task and returns a future', 'launch policies async and deferred', 'future::get waits and rethrows exceptions', 'promise and future pass a value between threads', 'packaged_task wraps a callable', 'a future returned from async blocks in its destructor', 'thread pools are better for many tasks'],
   'Should explain the tools and at least one pitfall.'),

  (3, 'Coroutines', 'hard',
   'What are C++20 coroutines? Explain co_await, co_yield and co_return, what a promise type is, and what kinds of problems coroutines solve.',
   array['functions that can suspend and resume with co_await, co_yield and co_return', 'the compiler transforms them into state machines', 'they require a promise type and awaitable types', 'use cases: generators, asynchronous I/O and lazy sequences', 'coroutine frames are usually heap allocated', 'the lifetime of arguments across suspension points is a common bug', 'library support is still evolving'],
   'Should explain the three keywords and realistic uses with a caution.'),

  (3, 'Modules and Build Times', 'hard',
   'What are C++20 modules, and how do they differ from header files? What can you do today to reduce build times in a large C++ project?',
   array['headers are textually included and re-parsed in every file', 'modules are compiled once and imported', 'faster builds and better isolation', 'macros do not leak across module boundaries', 'export and import keywords', 'tooling and build system support varies', 'forward declarations, precompiled headers and unity builds reduce build time today'],
   'Should contrast headers and modules and give practical build-time techniques.'),

  (3, 'Debugging: C and C++ Differences', 'hard',
   'What does sizeof applied to a character literal evaluate to in C and in C++? Name one other well-known difference between the two languages that can break code when moving it from C to C++.',
   array['in C a character constant has type int, so sizeof gives sizeof(int)', 'in C++ a character literal has type char, so sizeof gives 1', 'C allows implicit conversion from void * to other pointer types, C++ does not', 'C++ needs an explicit cast on malloc results', 'C++ has stricter type checking and extra reserved words', 'compile C code with a C compiler or use extern "C" at the boundary'],
   'Must give both results and at least one more real difference.'),

  (3, 'Testing and Static Analysis', 'hard',
   'How do you test and analyze C++ code? Discuss unit testing frameworks, sanitizers, static analysis, fuzzing and continuous integration.',
   array['unit tests with Google Test or Catch2', 'test doubles by using interfaces and dependency injection', 'AddressSanitizer, UndefinedBehaviorSanitizer and ThreadSanitizer', 'Valgrind for memory errors', 'clang-tidy and cppcheck for static analysis', 'run all checks in CI', 'fuzz testing for parsers and input handling'],
   'Should name concrete tools in each category and how they fit together.'),

  (3, 'Design: Thread Pool', 'hard',
   'How would you design a thread pool in C++? Describe the worker threads, the task queue, synchronization, returning results, shutdown and error handling.',
   array['a fixed set of worker threads', 'a thread-safe queue of tasks guarded by a mutex and condition variable', 'submit returns a future', 'graceful shutdown with a stop flag and joining the threads', 'handle exceptions thrown by tasks', 'a bounded queue applies back pressure', 'avoid deadlocks by not waiting on pool tasks from inside the pool'],
   'Should describe a complete, correct design including shutdown.'),

  (3, 'Behavioural: Code Review', 'hard',
   'Tell me about a code review that changed your mind or improved a C++ design. What did you look for in reviews, and how do you give and receive feedback?',
   array['a specific, honest example', 'what you look for: correctness, readability, safety and tests', 'giving feedback respectfully and with reasons', 'receiving feedback openly', 'handling disagreement with evidence', 'what changed as a result', 'lessons about team practice'],
   'This is a behavioural question. Reward specific, honest detail and a constructive attitude. A vague answer without a concrete example should score low.')
) as v(round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'cpp';