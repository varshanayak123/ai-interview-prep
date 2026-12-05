insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, v.round, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  -- ============ ROUND 1: FUNDAMENTALS ============
  (1, 'C vs C++', 'easy',
   'What are the main differences between C and C++? Why is C++ described as a multi-paradigm language?',
   array['C++ adds classes and object-oriented programming', 'templates and generic programming', 'references, namespaces and function overloading', 'exceptions and RAII', 'the Standard Template Library', 'still supports procedural and low-level programming'],
   'Should name several concrete language features and explain that C++ supports procedural, object-oriented and generic styles.'),

  (1, 'Namespaces', 'easy',
   'What is a namespace in C++? Why is using namespace std often discouraged, especially in header files?',
   array['namespaces prevent name collisions', 'std contains the standard library names', 'scope resolution operator ::', 'using directive pulls all names into scope', 'in headers it forces the choice on every file that includes it', 'prefer the std:: prefix or specific using declarations'],
   'Should explain collisions and why using directives in headers are risky.'),

  (1, 'Types and auto', 'easy',
   'Explain the basic data types in C++. What does the auto keyword do, and when would you avoid it?',
   array['int, double, char, bool and size modifiers', 'auto deduces the type at compile time', 'C++ stays statically typed', 'useful for long iterator and template types', 'can hurt readability when the type is unclear', 'auto drops references and const unless written explicitly'],
   'Should explain that auto is compile-time deduction, not dynamic typing, and give a balanced view.'),

  (1, 'References vs Pointers', 'medium',
   'What is the difference between a reference and a pointer in C++? When would you use each?',
   array['a reference is an alias for an existing object', 'must be initialized and cannot be reseated', 'no null reference', 'a pointer can be null and can be reassigned', 'pointer arithmetic', 'references for parameters, pointers for optional or reassignable targets'],
   'Should compare initialization, reseating and null, and give a sensible rule for choosing.'),

  (1, 'Passing Arguments', 'medium',
   'What are the ways to pass arguments to a function in C++? When should you pass by const reference?',
   array['by value makes a copy', 'by reference lets the function modify the caller variable', 'by pointer', 'const reference avoids copying and prevents modification', 'good for large objects such as std::string or std::vector', 'small built-in types are usually passed by value'],
   'Should compare the options and explain why const reference is common for large objects.'),

  (1, 'Class vs struct', 'easy',
   'What is the difference between a class and a struct in C++?',
   array['default access is private for class and public for struct', 'default inheritance follows the same rule', 'otherwise they are equivalent', 'convention: struct for simple data, class for objects with behavior and invariants'],
   'Must state the default access difference and that otherwise they are the same.'),

  (1, 'Constructors and Destructors', 'medium',
   'Explain constructors and destructors. What is a member initializer list and why is it preferred?',
   array['constructor initializes an object', 'destructor cleans up when the object is destroyed', 'initializer list initializes members directly before the body runs', 'required for const members and reference members', 'members are initialized in declaration order', 'avoids extra assignment'],
   'Should explain both special functions and the benefits of the initializer list.'),

  (1, 'Encapsulation', 'easy',
   'Explain public, private and protected access in C++. Why do we hide data members and expose member functions?',
   array['public is accessible everywhere', 'private only inside the class', 'protected also in derived classes', 'encapsulation protects invariants', 'getters and setters can validate', 'friend as a controlled exception'],
   'Should explain the three levels and the reason for data hiding.'),

  (1, 'Function Overloading', 'medium',
   'What is function overloading in C++? How are default arguments related, and what problems can arise?',
   array['same name with different parameter lists', 'resolved at compile time', 'return type alone is not enough', 'default arguments fill in missing parameters', 'ambiguity between overloads and defaults', 'default arguments are placed from the right'],
   'Should explain compile-time resolution and mention ambiguity as a pitfall.'),

  (1, 'const Correctness', 'medium',
   'What does const mean in C++? Explain const variables, const member functions and const pointers.',
   array['const variables cannot be modified', 'a const member function promises not to change the object', 'a const object can only call const member functions', 'pointer to const versus const pointer', 'const correctness catches bugs at compile time'],
   'Should cover variables, member functions and pointers correctly.'),

  (1, 'Strings', 'easy',
   'How is std::string different from a C-style character array? Name several things std::string makes easier.',
   array['manages its own memory', 'knows its size', 'concatenation with + and comparison with ==', 'methods such as find, substr and append', 'c_str() for C interfaces', 'no manual null terminator handling'],
   'Should compare safety and convenience clearly.'),

  (1, 'Arrays and vector', 'easy',
   'Compare a built-in array, std::array and std::vector. When would you choose each?',
   array['built-in array has a fixed size and decays to a pointer', 'std::array is a fixed-size wrapper with size and iterators', 'std::vector resizes dynamically', 'at() checks bounds while operator[] does not', 'contiguous memory in all three', 'vector is the usual default'],
   'Should compare fixed versus dynamic size and recommend vector as the default.'),

  (1, 'new and delete', 'medium',
   'How do new and delete work? What is the difference between new and malloc, and between delete and delete[]?',
   array['new allocates memory and calls the constructor', 'delete calls the destructor and frees memory', 'malloc only allocates raw memory', 'new[] must be paired with delete[]', 'mismatching them is undefined behavior', 'prefer smart pointers and containers over raw new'],
   'Should explain constructor and destructor calls and the array form.'),

  (1, 'static and this', 'medium',
   'What are static data members and static member functions? What is the this pointer?',
   array['static members belong to the class, not an object', 'shared by all objects', 'static member functions have no this pointer', 'this points to the current object', 'returning *this enables method chaining', 'static data members need a definition outside the class unless declared inline'],
   'Should explain static members and this with a use case such as chaining or a counter.'),

  (1, 'Streams', 'easy',
   'How do cin and cout work? What is the difference between std::endl and a newline character, and why does getline exist?',
   array['iostream with << and >> operators', 'cin stops reading at whitespace', 'getline reads a whole line', 'endl writes a newline and flushes the stream', 'a newline character alone does not flush and is faster', 'leftover newline in the input buffer'],
   'Should explain stream operators and the endl versus newline difference.'),

  -- ============ ROUND 2: INTERMEDIATE ============
  (2, 'OOP Principles', 'medium',
   'Explain the four pillars of object-oriented programming and show how C++ supports each one.',
   array['encapsulation with access specifiers', 'inheritance with derived classes', 'polymorphism through virtual functions and overloading', 'abstraction with abstract classes and interfaces', 'classes and objects'],
   'Should name all four pillars and connect each to C++ features with a small example.'),

  (2, 'Inheritance', 'medium',
   'How does inheritance work in C++? Explain public, protected and private inheritance and the order in which constructors and destructors run.',
   array['derived class reuses base class members', 'public inheritance models is-a', 'protected and private inheritance change accessibility', 'base constructor runs before derived constructor', 'destructors run in reverse order', 'the initializer list calls the base constructor with arguments'],
   'Should explain the inheritance modes and the construction and destruction order.'),

  (2, 'Virtual Functions', 'hard',
   'What is a virtual function? Explain how runtime polymorphism works, including the role of the vtable, and why the override keyword is useful.',
   array['virtual enables dynamic dispatch through base pointers or references', 'each polymorphic object has a vptr to a vtable', 'the call is resolved at runtime', 'override makes the compiler check the signature', 'non-virtual functions are resolved at compile time', 'small runtime cost'],
   'Should explain dynamic dispatch and the vtable idea. Strong answers mention override and the cost.'),

  (2, 'Virtual Destructors', 'hard',
   'Why should a base class with virtual functions have a virtual destructor? What happens if it does not?',
   array['deleting a derived object through a base pointer', 'without a virtual destructor the derived destructor is skipped', 'undefined behavior and resource leaks', 'make the base destructor virtual', 'classes not meant for inheritance need not be virtual'],
   'Must explain the undefined behavior and the fix.'),

  (2, 'Abstract Classes', 'medium',
   'What is an abstract class in C++? How do you declare a pure virtual function, and how would you design an interface?',
   array['pure virtual function declared with = 0', 'abstract class cannot be instantiated', 'derived classes must implement pure virtual functions', 'interface as a class with only pure virtual functions', 'virtual destructor in interfaces', 'program to the interface, not the implementation'],
   'Should show the pure virtual syntax and the idea of an interface.'),

  (2, 'Operator Overloading', 'medium',
   'What is operator overloading? Show how you would overload + and << for a class, and say which operators cannot be overloaded.',
   array['operators as functions with special names', 'member versus non-member (friend) implementations', 'operator<< is usually a non-member taking an ostream reference', 'keep the natural meaning of the operator', 'cannot overload ::, ., .*, ?: and sizeof', 'return by reference or value as appropriate'],
   'Should give correct signatures and mention some operators that cannot be overloaded.'),

  (2, 'Copy Constructor and Deep Copy', 'hard',
   'What are the copy constructor and the copy assignment operator? Explain shallow versus deep copy and when the compiler generated versions are not enough.',
   array['copy constructor creates an object from another', 'copy assignment replaces an existing object', 'default versions copy members one by one', 'a class holding a raw pointer needs a deep copy', 'shallow copy leads to double delete', 'rule of three', 'self-assignment check'],
   'Must explain the raw pointer problem and the need for custom copy operations.'),

  (2, 'Templates', 'medium',
   'What are templates in C++? Explain function templates and class templates, and how they differ from macros and from overloading.',
   array['generic code written once for many types', 'instantiated at compile time', 'type-safe, unlike macros', 'definitions usually live in headers', 'template specialization', 'compile errors can be long and complicated'],
   'Should explain compile-time instantiation and give an example such as a generic max function.'),

  (2, 'STL Containers', 'medium',
   'Give an overview of the main STL containers. How do vector, list, deque, set, map and unordered_map differ, and how do you choose?',
   array['vector is a contiguous dynamic array', 'list is a doubly linked list', 'deque supports efficient insertion at both ends', 'set and map are ordered', 'unordered_set and unordered_map use hashing', 'choose by access pattern and complexity'],
   'Should compare several containers and justify a choice by the operations needed.'),

  (2, 'vector Internals', 'medium',
   'How does std::vector grow? Explain size versus capacity, reserve, and why push_back is amortized O(1).',
   array['size is the number of elements, capacity is the allocated space', 'reallocation copies or moves elements to new memory', 'capacity typically grows geometrically', 'reserve avoids repeated reallocation', 'reallocation invalidates iterators and references', 'amortized constant time for push_back'],
   'Should distinguish size and capacity and explain amortized cost and invalidation.'),

  (2, 'map vs unordered_map', 'medium',
   'Compare std::map and std::unordered_map. How are they implemented, and what are the complexity and key requirements of each?',
   array['map is usually a balanced tree and keeps keys sorted', 'operations are O(log n)', 'unordered_map uses a hash table', 'average O(1) with worst case O(n)', 'map needs a comparison, unordered_map needs hash and equality', 'iteration order differs'],
   'Should compare implementation, complexity and requirements correctly.'),

  (2, 'Iterators and Algorithms', 'medium',
   'What are iterators and how do they connect containers to algorithms? Explain the erase-remove idiom.',
   array['iterators generalise pointers', 'begin and end define a range', 'algorithms such as sort, find and count_if work on ranges', 'lambdas can be passed to algorithms', 'remove moves unwanted elements to the end', 'erase then removes them from the container'],
   'Should explain iterators and ranges and give a correct erase-remove explanation.'),

  (2, 'Exception Handling', 'medium',
   'How does exception handling work in C++? Explain try, catch and throw, why you catch by const reference, and why destructors should not throw.',
   array['throw raises an exception', 'catch blocks match by type', 'catch by const reference to avoid slicing and copies', 'stack unwinding destroys local objects', 'standard exception classes derive from std::exception', 'throwing from a destructor during unwinding terminates the program', 'noexcept'],
   'Should explain the mechanism and the two best practices.'),

  (2, 'Smart Pointers', 'medium',
   'What are smart pointers? Compare unique_ptr, shared_ptr and weak_ptr and explain when to use each.',
   array['automatic memory management through RAII', 'unique_ptr has exclusive ownership and cannot be copied', 'shared_ptr uses reference counting', 'weak_ptr observes without owning and breaks cycles', 'make_unique and make_shared', 'prefer unique_ptr by default'],
   'Should compare the three types and recommend unique_ptr as the default.'),

  (2, 'Multiple Inheritance', 'hard',
   'What is the diamond problem in C++ multiple inheritance, and how does virtual inheritance solve it?',
   array['a class inherits from two classes that share a common base', 'two copies of the base subobject without virtual inheritance', 'ambiguity when accessing base members', 'virtual inheritance keeps a single shared base', 'the most derived class initializes the virtual base', 'prefer interfaces or composition to deep hierarchies'],
   'Should describe the ambiguity and the virtual inheritance solution.'),

  -- ============ ROUND 3: ADVANCED / JOB ============
  (3, 'RAII', 'hard',
   'What is RAII? Explain why it is central to C++ and give examples beyond memory management.',
   array['resource acquisition is initialization', 'acquire in the constructor and release in the destructor', 'resources are released even when exceptions occur', 'examples: smart pointers, lock_guard, file streams', 'avoids manual cleanup and leaks', 'ties resource lifetime to scope'],
   'Should explain the idea with at least two examples and the link to exception safety.'),

  (3, 'Move Semantics', 'hard',
   'What are rvalue references and move semantics? Explain std::move, the move constructor and the rule of five.',
   array['rvalue reference T&& binds to temporaries', 'moving transfers resources instead of copying', 'std::move casts to an rvalue and does not move by itself', 'moved-from object stays valid but unspecified', 'rule of five: destructor, copy and move constructors and assignments', 'noexcept moves improve container performance'],
   'Should explain moving versus copying and the rule of five. Strong answers note that std::move only casts.'),

  (3, 'Lambdas', 'hard',
   'Explain C++ lambda expressions and capture modes. What problems can capturing by reference cause, and how does std::function relate to lambdas?',
   array['syntax with capture list, parameters and body', 'capture by value and by reference', 'dangling reference when the lambda outlives the captured variable', 'mutable lambdas', 'each lambda has its own unnamed type', 'std::function can store any callable with some overhead'],
   'Should explain captures and the dangling reference risk.'),

  (3, 'Memory Bugs and Tools', 'hard',
   'Describe common memory bugs in C++ such as leaks, dangling pointers, double delete and use after free. How do you prevent them and which tools help find them?',
   array['leaks from missing delete', 'dangling pointers and references to destroyed objects', 'double delete', 'prevent with smart pointers, containers and RAII', 'Valgrind', 'AddressSanitizer and UndefinedBehaviorSanitizer', 'clear ownership rules'],
   'Should define the bugs, give prevention through modern C++ and name concrete tools.'),

  (3, 'Object Slicing', 'hard',
   'What is object slicing? Show how it happens and how to avoid it.',
   array['copying a derived object into a base object by value', 'derived members are lost', 'virtual behavior is lost', 'pass by reference or pointer instead', 'store pointers or smart pointers in containers of polymorphic objects', 'make base classes non-copyable if needed'],
   'Must show a slicing example and the remedy.'),

  (3, 'Virtual Calls in Constructors', 'hard',
   'What happens if you call a virtual function from a base class constructor or destructor? Explain why.',
   array['the derived part is not yet constructed or already destroyed', 'the call resolves to the base class version', 'the vptr points to the base vtable during that time', 'can cause surprising behavior or pure virtual call errors', 'use a separate init function or a factory instead'],
   'Must state that the base version is called and explain the construction order reason.'),

  (3, 'shared_ptr Internals', 'hard',
   'How does shared_ptr work internally? Explain the control block, make_shared, reference cycles and thread-safety guarantees.',
   array['control block holds strong and weak reference counts', 'reference count updates are atomic', 'the pointed-to object is not automatically thread-safe', 'make_shared allocates the object and control block together', 'cycles prevent destruction and are solved with weak_ptr', 'avoid creating two shared_ptr from the same raw pointer'],
   'Should explain counting, cycles and the thread-safety limits.'),

  (3, 'Multithreading and Data Races', 'hard',
   'What is a data race? Explain std::thread, std::mutex, std::lock_guard and std::atomic, and how deadlock can occur.',
   array['data race from unsynchronized access where at least one is a write', 'a data race is undefined behavior', 'mutex protects critical sections', 'lock_guard and scoped_lock release automatically', 'atomic for simple shared counters or flags', 'deadlock from inconsistent lock ordering', 'join or detach threads'],
   'Should explain data races and the main tools, with a deadlock example.'),

  (3, 'Thread-Safe Queue', 'hard',
   'How would you implement a thread-safe queue for a producer-consumer program? Explain the role of the mutex and condition variable.',
   array['mutex protects the underlying queue', 'condition_variable lets consumers wait until data exists', 'wait with a predicate to handle spurious wakeups', 'notify_one or notify_all after push', 'a shutdown flag so waiting threads can exit', 'unique_lock is needed with condition_variable'],
   'Should describe a correct wait and notify design including the predicate.'),

  (3, 'Undefined Behavior', 'hard',
   'What is undefined behavior in C++? Give several examples and explain why it is dangerous even if the program seems to work.',
   array['no guarantees about program behavior', 'examples: out-of-bounds access, null dereference, signed integer overflow, use after free, data races', 'optimizers assume it never happens', 'may work in tests and fail later', 'sanitizers and compiler warnings help'],
   'Should define it, give at least three examples and explain the danger.'),

  (3, 'Iterator Invalidation', 'hard',
   'What is iterator invalidation? Give examples for vector and map, and show the correct way to erase elements while looping.',
   array['an iterator becomes invalid after certain container changes', 'vector reallocation invalidates all iterators', 'erasing invalidates iterators at and after the erased element', 'map erase invalidates only the erased element', 'use the iterator returned by erase', 'erase-remove idiom or erase_if'],
   'Should give correct examples and the safe erase pattern.'),

  (3, 'constexpr and Compile-Time Computation', 'hard',
   'What is constexpr in C++? How does it differ from const, and how can it move work from run time to compile time?',
   array['constexpr values and functions can be evaluated at compile time', 'const only means read-only', 'constexpr enables use in array sizes and template arguments', 'moves checks and work from runtime to compile time', 'if constexpr in templates', 'limitations on what constexpr code can do'],
   'Should distinguish constexpr from const and give a realistic benefit.'),

  (3, 'Performance Tuning', 'hard',
   'A C++ program is too slow. How would you find the bottleneck and what common optimizations would you consider?',
   array['measure first with a profiler', 'compile with optimization flags', 'choose better algorithms and data structures', 'avoid unnecessary copies with references and move', 'reserve capacity in vectors', 'cache-friendly contiguous data', 'avoid virtual calls and allocations in hot loops'],
   'Should begin with profiling and give several concrete, correct optimizations.'),

  (3, 'Problem Solving: LRU Cache', 'hard',
   'Design an LRU cache with O(1) get and put in C++. Which STL containers would you combine and how?',
   array['hash map from key to list iterator', 'doubly linked list keeps usage order', 'move the accessed item to the front with splice', 'evict from the back when capacity is exceeded', 'O(1) average time for both operations', 'thread safety needs a mutex'],
   'Should combine unordered_map and list correctly and explain how O(1) is achieved.'),

  (3, 'Project Discussion', 'hard',
   'Tell me about a C++ project you built. What was the hardest technical problem, how did you solve it, and what would you improve?',
   array['clear description of the project and your role', 'a specific technical challenge', 'reasoning behind the solution', 'tools used for building, debugging or profiling', 'result or outcome', 'honest reflection and lessons learned'],
   'This is a behavioural and technical question. Reward specific, honest detail. A vague answer without a concrete problem should score low.')
) as v(round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'cpp';