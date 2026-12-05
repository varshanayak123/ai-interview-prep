insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, v.round, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  -- ============ ROUND 1: FUNDAMENTALS ============
  (1, 'Compilation Process', 'easy',
   'Describe the stages a C source file goes through to become an executable. What does the #include directive do?',
   array['preprocessing: expands macros and #include', 'compilation to assembly', 'assembly to object code', 'linking with libraries to produce the executable', '#include copies the contents of a header file', 'header files hold declarations'],
   'Should name the four stages in order and explain what the preprocessor does with #include.'),

  (1, 'Data Types', 'easy',
   'What are the basic data types in C? Why can the size of int differ between platforms, and how do you find the size on your system?',
   array['char, int, float, double and their modifiers short, long, signed, unsigned', 'sizes depend on the compiler and architecture', 'sizeof operator', 'fixed-width types in stdint.h such as int32_t', 'limits in limits.h'],
   'Should list the basic types and explain that sizes are implementation-dependent. Bonus for fixed-width types.'),

  (1, 'Storage Classes', 'medium',
   'Explain the storage classes auto, static, extern and register in C. How does a static local variable behave?',
   array['auto is the default for local variables', 'static local keeps its value between calls', 'static at file level limits visibility to that file', 'extern refers to a variable defined elsewhere', 'register is a hint to keep a variable in a register', 'lifetime and scope'],
   'Should explain scope and lifetime for each class, especially static local variables.'),

  (1, 'Operators', 'medium',
   'What is the difference between pre-increment (++i) and post-increment (i++)? Why is an expression like i = i++ + ++i a problem?',
   array['pre-increment changes the value before it is used', 'post-increment uses the value and then changes it', 'both modify the variable', 'modifying a variable twice without a sequence point is undefined behavior', 'avoid combining several side effects in one expression'],
   'Should explain both forms correctly and recognise that the combined expression is undefined behavior.'),

  (1, 'Control Flow', 'easy',
   'Compare while and do-while loops. What is fall-through in a switch statement and how do you control it?',
   array['while checks the condition before the body', 'do-while runs the body at least once', 'switch cases fall through without break', 'break ends a case', 'default case', 'switch works on integer and character values'],
   'Should explain both loops and fall-through with break. Bonus for mentioning that switch needs integral values.'),

  (1, 'Arrays', 'easy',
   'How do arrays work in C? Does C check array bounds, and what happens if you write outside an array?',
   array['contiguous block of memory', 'zero-based indexing', 'no automatic bounds checking', 'out-of-bounds access is undefined behavior', 'can corrupt memory or crash', 'size must be tracked by the programmer'],
   'Must state that C does not check bounds and that out-of-bounds access is undefined behavior.'),

  (1, 'Strings', 'medium',
   'How are strings represented in C? Explain the null terminator and the difference between char s[] = "hi" and char *s = "hi".',
   array['array of characters ending with a null byte', 'strlen does not count the null terminator', 'char s[] is a modifiable array copy', 'char *s points to a string literal that must not be modified', 'string literals may be stored in read-only memory', 'need space for the terminator'],
   'Should explain the null terminator and the array versus pointer-to-literal difference.'),

  (1, 'Functions', 'easy',
   'How do you declare, define and call a function in C? What is a function prototype and why is it useful?',
   array['return type, name and parameter list', 'declaration versus definition', 'prototype tells the compiler the signature before use', 'catches argument mismatch errors', 'prototypes usually live in header files', 'void for no return value'],
   'Should distinguish declaration from definition and explain the role of the prototype.'),

  (1, 'Pass by Value', 'medium',
   'Does C support pass by reference? How can a function modify a variable that belongs to its caller?',
   array['C passes arguments by value', 'the function receives a copy', 'pass a pointer to simulate pass by reference', 'dereference the pointer inside the function', 'example: a swap function using pointers', 'arrays decay to pointers'],
   'Must state that C is pass by value and show the pointer technique, such as a swap function.'),

  (1, 'Pointers', 'easy',
   'What is a pointer? Explain the address-of (&) and dereference (*) operators with a short example.',
   array['a pointer stores a memory address', '& gives the address of a variable', '* accesses the value at an address', 'pointer declaration int *p', 'NULL pointer', 'initialize pointers before use'],
   'Should define a pointer and use both operators correctly. Bonus for mentioning NULL and initialization.'),

  (1, 'Arrays and Pointers', 'medium',
   'How are arrays and pointers related in C? What does arr[i] mean in terms of pointer arithmetic?',
   array['array name decays to a pointer to its first element', 'arr[i] is equivalent to *(arr + i)', 'pointer arithmetic scales by the element size', 'arrays and pointers are not identical', 'sizeof differs for arrays and pointers'],
   'Should explain decay and the arr[i] equivalence and note that arrays and pointers are not the same thing.'),

  (1, 'Macros and const', 'medium',
   'What is the difference between #define constants and const variables? Name a pitfall of function-like macros.',
   array['macros are text substitution by the preprocessor', 'const variables have a type and obey scope rules', 'macros have no type checking', 'missing parentheses cause wrong results', 'arguments may be evaluated more than once', 'enum or const is often safer'],
   'Should compare both and give a concrete macro pitfall, such as missing parentheses or double evaluation.'),

  (1, 'Input and Output', 'easy',
   'How do printf and scanf use format specifiers? Name two common mistakes beginners make with scanf.',
   array['%d, %f, %c and %s specifiers', 'scanf needs the address of the variable', 'forgetting & causes undefined behavior', 'buffer overflow with %s and no width limit', 'leftover newline in the input buffer', 'check the return value of scanf'],
   'Should explain format specifiers and name realistic scanf mistakes.'),

  (1, 'Structures', 'easy',
   'What is a struct in C? How do you access members through a struct variable and through a pointer to a struct?',
   array['groups related variables of different types', 'dot operator for variables', 'arrow operator for pointers', 'ptr->member equals (*ptr).member', 'structs can be passed by value or by pointer', 'initialization'],
   'Should explain structs and both access operators correctly.'),

  (1, 'typedef and enum', 'easy',
   'What do typedef and enum do in C, and why would you use them?',
   array['typedef creates an alias for a type', 'common with structs and function pointers', 'enum defines named integer constants', 'enum values start at 0 by default', 'improves readability and avoids magic numbers'],
   'Should explain both and give a reason for each.'),

  -- ============ ROUND 2: INTERMEDIATE ============
  (2, 'Dynamic Memory', 'medium',
   'Explain malloc, calloc, realloc and free. What should you check after allocating memory?',
   array['malloc allocates uninitialized memory', 'calloc allocates and zeroes memory', 'realloc resizes a block and may move it', 'free releases memory', 'check the result for NULL', 'every allocation needs one matching free', 'realloc should not overwrite the only pointer'],
   'Should compare the functions and mention NULL checks. Strong answers know the realloc pitfall.'),

  (2, 'Memory Errors', 'medium',
   'What are memory leaks, dangling pointers and double frees? How can each one be avoided?',
   array['leak: allocated memory never freed', 'dangling pointer points to freed memory', 'double free corrupts the heap', 'set pointers to NULL after free', 'clear ownership rules', 'tools such as Valgrind or AddressSanitizer'],
   'Should define all three and give practical prevention techniques.'),

  (2, 'Stack vs Heap', 'medium',
   'What is the difference between stack and heap memory in a C program? When would you use each?',
   array['stack holds local variables and call frames', 'stack memory is released automatically', 'heap memory is managed manually', 'heap suits large or long-lived data', 'stack has limited size and can overflow', 'returning the address of a local variable is a bug'],
   'Should compare lifetime, management and size limits. Bonus for the local-variable address bug.'),

  (2, 'Pointers to Pointers', 'medium',
   'What is a pointer to a pointer? How would you allocate and free a 2D array dynamically?',
   array['int ** stores the address of a pointer', 'array of row pointers each allocated separately', 'or one contiguous block with index arithmetic', 'free each row and then the row array', 'modifying a pointer inside a function needs a pointer to it'],
   'Should explain double pointers and a correct allocate and free sequence.'),

  (2, 'Function Pointers', 'medium',
   'What is a function pointer? Show how you would declare one and use it as a callback.',
   array['stores the address of a function', 'declaration syntax such as int (*fp)(int, int)', 'call through the pointer', 'callbacks such as the comparator for qsort', 'tables of functions for dispatch', 'typedef makes declarations readable'],
   'Should show a correct declaration and a realistic use such as callbacks.'),

  (2, 'String Functions and Safety', 'medium',
   'Compare strcpy, strncpy and snprintf. Why is strcpy considered dangerous, and what is the difference between strlen and sizeof?',
   array['strcpy does not check the destination size', 'buffer overflow risk', 'strncpy may not null-terminate', 'snprintf limits output and terminates', 'strlen counts characters until the null byte', 'sizeof gives the size of the whole array or pointer'],
   'Should explain the overflow risk and the safer alternatives, and distinguish strlen from sizeof.'),

  (2, 'Struct Padding', 'hard',
   'What is structure padding and alignment? Why can sizeof a struct be larger than the sum of its members, and how can you reduce it?',
   array['processors prefer aligned memory access', 'compiler inserts padding bytes between members', 'trailing padding for arrays of structs', 'order members from largest to smallest to reduce padding', 'packing attributes and their cost', 'portability concerns'],
   'Should explain why padding exists and how member order affects size.'),

  (2, 'struct vs union', 'medium',
   'What is the difference between a struct and a union? Give a use case for a union.',
   array['struct members have separate memory', 'union members share the same memory', 'union size is the size of its largest member', 'only one member is valid at a time', 'use cases: tagged variants, saving memory, interpreting data in different ways'],
   'Should explain the memory layout difference and give a sensible use case.'),

  (2, 'Linked List', 'medium',
   'How would you implement a singly linked list in C? Describe how to insert at the head, traverse the list and free all nodes safely.',
   array['node struct with data and next pointer', 'malloc a new node and check for NULL', 'insert at head by updating the head pointer', 'traverse until next is NULL', 'free nodes one by one while saving the next pointer', 'pass a pointer to the head pointer to modify it'],
   'Should describe the node structure and correct insertion, traversal and freeing. Strong answers handle the head pointer update properly.'),

  (2, 'File Handling', 'medium',
   'How do you read from and write to a file in C? Explain fopen modes, error checking and why fclose matters.',
   array['fopen with modes r, w, a and their binary variants', 'check the returned pointer for NULL', 'fgets, fprintf, fread and fwrite', 'fclose flushes buffers and releases the handle', 'perror or errno to report errors', 'text versus binary mode'],
   'Should show the open, use and close flow with error checking.'),

  (2, 'Bitwise Operations', 'medium',
   'Explain the bitwise operators in C. How would you set, clear, toggle and test a specific bit, and how could you count the set bits in an integer?',
   array['AND, OR, XOR, NOT and shifts', 'set a bit with OR and a mask', 'clear with AND and an inverted mask', 'toggle with XOR', 'test with AND', 'count bits by looping or with n & (n - 1)'],
   'Should give correct masks for all four operations and one way to count set bits.'),

  (2, 'const and Pointers', 'medium',
   'Explain the difference between const int *p, int *const p and const int *const p.',
   array['pointer to constant data: the value cannot be changed through p', 'constant pointer: p cannot point elsewhere', 'both constant in the third form', 'read declarations from right to left', 'const correctness in function parameters'],
   'Must distinguish all three forms correctly.'),

  (2, 'Linkage and Headers', 'medium',
   'Explain static and extern at file level, why header files need include guards, and what belongs in a header versus a source file.',
   array['static at file level gives internal linkage', 'extern declares a variable defined in another file', 'include guards or pragma once prevent double inclusion', 'headers hold declarations and prototypes', 'source files hold definitions', 'defining variables in headers causes multiple-definition errors'],
   'Should explain linkage and include guards and what goes in a header.'),

  (2, 'Recursion', 'medium',
   'What is recursion? Write or describe a recursive function to compute a factorial, and explain the base case and the risk of stack overflow.',
   array['function calls itself on a smaller problem', 'base case stops the recursion', 'each call uses a stack frame', 'deep recursion can overflow the stack', 'iteration can be safer or faster', 'tail recursion and compiler optimisation'],
   'Should show a correct recursive structure with a base case and mention stack usage.'),

  (2, 'Problem Solving: Reverse a String', 'medium',
   'How would you reverse a string in place in C? Explain your approach, its time and space complexity, and edge cases.',
   array['two pointers moving from both ends', 'swap characters until the pointers meet', 'O(n) time and O(1) extra space', 'find the length with strlen', 'handle empty string and NULL pointer', 'the string must be modifiable, not a literal'],
   'Should give a working two-pointer approach with complexity and edge cases.'),

  -- ============ ROUND 3: ADVANCED / JOB ============
  (3, 'Undefined Behavior', 'hard',
   'What is undefined behavior in C? Give several examples and explain why it is dangerous even when a program appears to work.',
   array['the standard places no requirements on the result', 'examples: null dereference, out-of-bounds access, signed integer overflow, uninitialized reads, use after free', 'may work in testing and fail later', 'compiler optimisations can assume it never happens', 'tools: sanitizers and compiler warnings'],
   'Should define undefined behavior, give at least three examples and explain why it is dangerous.'),

  (3, 'Buffer Overflow and Security', 'hard',
   'What is a buffer overflow? Explain why functions like gets and strcpy are dangerous and what you can do to prevent such vulnerabilities.',
   array['writing past the end of a buffer', 'can overwrite return addresses and enable code execution', 'gets cannot limit input and was removed from the standard', 'use fgets, snprintf and explicit length checks', 'stack canaries, ASLR and non-executable stacks as mitigations', 'validate all external input'],
   'Should explain the attack surface and give both coding practices and system mitigations.'),

  (3, 'Debugging Segmentation Faults', 'hard',
   'Your C program crashes with a segmentation fault. List common causes and describe how you would find the exact problem.',
   array['null or invalid pointer dereference', 'use after free', 'stack overflow from deep recursion', 'out-of-bounds access', 'compile with -g and run in gdb', 'read the backtrace and inspect variables', 'core dumps and AddressSanitizer'],
   'Should give realistic causes and a concrete debugging workflow with gdb or sanitizers.'),

  (3, 'Memory Leak Detection', 'hard',
   'How do you find and prevent memory leaks in a large C program? Describe tools and coding conventions that help.',
   array['Valgrind memcheck and AddressSanitizer or LeakSanitizer', 'clear ownership rules for each allocation', 'matching allocate and free functions for each type', 'single cleanup path such as goto cleanup', 'tests that run under the leak checker', 'avoid returning ownership ambiguously'],
   'Should name tools and describe disciplined conventions, not only tell people to be careful.'),

  (3, 'Endianness', 'hard',
   'What is endianness? How can you check the byte order of a machine in C, and why does it matter when sending data over a network or storing it in files?',
   array['little-endian stores the least significant byte first', 'big-endian stores the most significant byte first', 'check by inspecting the first byte of an integer through a char pointer or union', 'network byte order is big-endian', 'htonl and ntohl conversion functions', 'portability of binary file formats'],
   'Should define both orders, show a way to detect it and explain why network code converts byte order.'),

  (3, 'volatile Keyword', 'hard',
   'What does the volatile keyword do in C? Where is it used, and does it make code thread-safe?',
   array['tells the compiler the value can change outside program control', 'prevents certain optimisations such as caching in a register', 'memory-mapped hardware registers', 'variables changed by signal handlers or interrupts', 'volatile does not provide atomicity or ordering between threads', 'use atomics or mutexes for threading'],
   'Should explain the purpose with a hardware or interrupt example and state that volatile is not a synchronization tool.'),

  (3, 'Error Handling', 'hard',
   'C has no exceptions. How do you handle errors in a robust C program? Discuss return codes, errno and cleanup of resources on failure.',
   array['functions return status codes or NULL', 'errno and strerror or perror', 'check every return value that can fail', 'cleanup path with goto to release resources in reverse order', 'consistent error conventions across the codebase', 'avoid ignoring errors silently'],
   'Should describe consistent return-code handling and a safe cleanup pattern.'),

  (3, 'Implementing memcpy and memmove', 'hard',
   'Implement strlen and memcpy in your own words. Why is memmove different from memcpy, and when does the difference matter?',
   array['strlen counts bytes until the null terminator', 'memcpy copies n bytes from source to destination', 'memcpy has undefined behavior when regions overlap', 'memmove handles overlapping regions correctly', 'copy backwards when the destination is after the source', 'cast void pointers to unsigned char pointers'],
   'Should explain both implementations and the overlap rule. Strong answers describe copy direction.'),

  (3, 'Debugging: String Literal', 'hard',
   'What happens when this program runs? A char pointer is set to the string literal "hello" and the first character is then modified through that pointer. Explain why and show how to fix it.',
   array['string literals are stored in read-only memory', 'modifying one is undefined behavior and usually a segmentation fault', 'use a char array initialized from the literal', 'or allocate with malloc and copy the string', 'declare the pointer as const char *'],
   'Must identify the read-only literal problem and give at least one correct fix.'),

  (3, 'Debugging: sizeof and Arrays', 'hard',
   'What does sizeof return for an array declared in main, compared with an array parameter inside a function that receives it? Explain the difference and how to handle it.',
   array['in main sizeof gives the total array size in bytes', 'an array parameter decays to a pointer', 'sizeof of the parameter gives the pointer size', 'pass the length as a separate argument', 'the number of elements is sizeof(arr) / sizeof(arr[0]) only where the array is declared'],
   'Must explain array-to-pointer decay and the practical rule of passing a length.'),

  (3, 'qsort and Comparators', 'hard',
   'How does qsort work with a comparison function? Write a comparator for integers and explain why returning a - b can be a bug.',
   array['qsort takes a base pointer, count, element size and comparator', 'comparator receives const void pointers', 'cast to the real type inside', 'return negative, zero or positive', 'a - b can overflow for large values', 'use comparisons such as (a > b) - (a < b)'],
   'Should show a correct comparator and identify the overflow pitfall.'),

  (3, 'Problem Solving: Reverse a Linked List', 'medium',
   'How would you reverse a singly linked list in C? Describe the iterative approach, its complexity and edge cases.',
   array['three pointers: previous, current and next', 'reverse each link as you walk the list', 'update the head at the end', 'O(n) time and O(1) space', 'empty list and single-node list', 'recursive version uses O(n) stack space'],
   'Should describe the pointer manipulation correctly with complexity and edge cases.'),

  (3, 'Threads and Race Conditions', 'hard',
   'What is a race condition? Explain how pthreads, mutexes and condition variables help, and how a deadlock can occur.',
   array['race condition from unsynchronized shared data', 'pthread_create and pthread_join', 'mutex lock and unlock around critical sections', 'condition variables for waiting on a state', 'deadlock from inconsistent lock ordering', 'keep critical sections short'],
   'Should explain the problem and the roles of mutexes and condition variables, with a deadlock example.'),

  (3, 'Multi-file Projects and Linking', 'hard',
   'How do you organise a C project into several files and build it? Explain what typically causes undefined reference and multiple definition errors, and the role of a Makefile.',
   array['separate compilation of each source file into object files', 'linker combines object files and libraries', 'undefined reference: missing definition or missing library', 'multiple definition: same symbol defined in several files, often a variable in a header', 'header guards and extern declarations', 'Makefile rebuilds only what changed'],
   'Should explain compilation units and linking and diagnose both linker errors correctly.'),

  (3, 'Project Discussion', 'hard',
   'Tell me about a C project you built. What was the hardest technical problem, how did you solve it, and what would you improve?',
   array['clear description of the project and your role', 'a specific technical challenge', 'reasoning behind the solution', 'tools used for debugging or building', 'result or outcome', 'honest reflection and lessons learned'],
   'This is a behavioural and technical question. Reward specific, honest detail. A vague answer without a concrete problem should score low.')
) as v(round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'c';