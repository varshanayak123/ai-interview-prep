insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, v.round, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  -- ============ ROUND 1: FUNDAMENTALS ============
  (1, 'History and Uses of C', 'easy',
   'Why was C created and why is it still widely used today? Name typical areas where C is the right choice and where it is not.',
   array['created for writing the Unix operating system', 'close to the hardware with little runtime overhead', 'portable across platforms', 'manual memory management gives control and responsibility', 'used in operating systems, embedded systems, drivers and databases', 'not ideal when safety, rapid development or rich abstractions matter more'],
   'Should give a historical reason and realistic use cases including limitations.'),

  (1, 'Literals and Constants', 'easy',
   'What kinds of literals does C have? Explain integer suffixes such as U and L, octal and hexadecimal literals, character constants and escape sequences, and the difference between a character constant and a string literal.',
   array['integer literals can be decimal, octal (leading 0) or hexadecimal (0x)', 'suffixes U, L and LL set the type', 'floating literals default to double, suffix f gives float', 'a character constant has type int in C', 'escape sequences such as newline, tab and the null character', 'a string literal is an array of char ending with a null byte', 'single quotes for characters, double quotes for strings'],
   'Should explain literal forms and distinguish a character constant from a string literal.'),

  (1, 'Type Conversion and Promotion', 'medium',
   'Explain implicit type conversion in C: integer promotion and the usual arithmetic conversions. What is surprising about comparing a signed and an unsigned integer?',
   array['integer promotion converts small types such as char and short to int', 'usual arithmetic conversions bring operands to a common type', 'int combined with double becomes double', 'comparing signed and unsigned converts the signed value to unsigned', 'a negative number can become a huge unsigned value', 'explicit casts make intent clear', 'compiler warnings help'],
   'Must explain promotion and the signed-unsigned comparison surprise with an example.'),

  (1, 'Signed vs Unsigned', 'medium',
   'What is the difference between signed and unsigned integers in C? What happens on overflow for each, and why is signed overflow dangerous?',
   array['unsigned arithmetic wraps around modulo 2^n by definition', 'signed overflow is undefined behavior', 'compilers may optimize assuming it never happens', 'size_t is unsigned, so a loop such as for (size_t i = n; i >= 0; i--) never ends', 'mixing signs causes bugs', 'use wider types or checks before arithmetic', 'limits.h defines the ranges'],
   'Should contrast defined unsigned wraparound with undefined signed overflow.'),

  (1, 'Truth Values and the = Bug', 'easy',
   'How does C represent true and false? Explain the classic bug of writing = instead of == in a condition, and how to protect yourself from it.',
   array['0 is false and any non-zero value is true', 'relational and logical operators produce 0 or 1', 'assignment inside a condition compiles and is a valid expression', 'if (x = 5) assigns and is always true', 'compiler warnings such as -Wall catch it', 'extra parentheses or putting the constant first', 'stdbool.h provides bool, true and false'],
   'Should explain truthiness and the = versus == bug with a prevention method.'),

  (1, 'Operator Precedence', 'medium',
   'What is operator precedence and associativity? Explain how *p++, (*p)++ and *++p differ, and why parentheses are a good habit.',
   array['postfix ++ binds tighter than unary *', '*p++ returns the value at p and then moves the pointer', '(*p)++ increments the pointed-to value', '*++p moves the pointer first, then reads', 'associativity decides grouping for operators of equal precedence', 'precedence does not define the evaluation order of operands', 'parentheses improve readability'],
   'Must explain the three pointer-increment forms correctly.'),

  (1, 'Loops and goto', 'easy',
   'Compare for, while and do-while loops in C, explain break and continue, and discuss when, if ever, goto is acceptable.',
   array['for for counted loops, while when the condition is checked first, do-while runs at least once', 'break leaves the loop and continue skips to the next iteration', 'break only exits the innermost loop', 'goto jumps to a label in the same function', 'acceptable for centralized error cleanup', 'overuse creates hard-to-follow code'],
   'Should compare the loops and give a balanced view on goto.'),

  (1, 'Standard Library Overview', 'easy',
   'Name the most commonly used standard headers in C and what they provide: stdio.h, stdlib.h, string.h, math.h, ctype.h and stdint.h.',
   array['stdio.h for input and output', 'stdlib.h for memory allocation, conversions, rand and exit', 'string.h for string and memory functions', 'math.h for mathematical functions, which may need -lm when linking', 'ctype.h for character classification', 'stdint.h for fixed-width integer types', 'stddef.h defines size_t and NULL'],
   'Should map each header to its purpose and mention at least one practical detail.'),

  (1, 'Character Handling', 'easy',
   'How do getchar, putchar and the functions in ctype.h work? Why does getchar return an int, and what is EOF?',
   array['getchar reads one character from standard input', 'it returns int so it can represent EOF as well as every char value', 'EOF is a negative constant, usually -1', 'storing the result in a char breaks the end-of-input check', 'isalpha, isdigit, toupper and tolower', 'cast to unsigned char before calling ctype functions'],
   'Must explain why getchar returns int and what EOF is.'),

  (1, 'Multi-dimensional Arrays', 'medium',
   'How are two-dimensional arrays stored in memory in C? Explain row-major order, initialization, and how to pass a 2D array to a function.',
   array['stored as one contiguous block in row-major order', 'int a[2][3] has 2 rows of 3 elements', 'initialization with nested braces', 'a[i][j] is *(*(a + i) + j)', 'when passing to a function all dimensions except the first must be given', 'alternatively pass a pointer plus the dimensions', 'an array of pointers is not a contiguous 2D array'],
   'Should explain row-major storage and the parameter rule.'),

  (1, 'Command-line Arguments', 'easy',
   'How does a C program receive command-line arguments? Explain argc and argv and write a loop that prints all arguments.',
   array['argc is the number of arguments including the program name', 'argv is an array of strings with argv[argc] equal to NULL', 'argv[0] is usually the program name', 'loop from 1 to argc - 1 for user arguments', 'convert numbers with strtol and check errors', 'validate the argument count and print usage'],
   'Should explain argc and argv and show a correct loop.'),

  (1, 'Scope and Shadowing', 'medium',
   'Explain block scope, function scope and file scope in C. What is variable shadowing and why can it be a source of bugs?',
   array['block scope for variables inside braces', 'function scope applies to labels', 'file scope for variables declared outside functions', 'an inner variable with the same name hides the outer one', 'shadowing can cause the wrong variable to be modified', 'compiler warning -Wshadow detects it', 'keep scopes small and names distinct'],
   'Should name the scopes and explain shadowing with its risk.'),

  (1, 'Conditional Compilation', 'medium',
   'How do #if, #ifdef, #ifndef and #else work? Give practical uses such as platform-specific code, debug builds and feature flags.',
   array['the preprocessor decides before compilation which code is kept', '#ifdef and #ifndef test whether a macro is defined', '#if tests a constant expression', '#else, #elif and #endif', 'platform-specific code such as _WIN32 or __linux__', 'debug code controlled by NDEBUG or a custom macro', 'too many conditions make code hard to read'],
   'Should explain the directives and give two realistic uses.'),

  (1, 'Formatted Output Pitfalls', 'medium',
   'What goes wrong when a printf format specifier does not match the argument type? Explain %zu, %ld and %p, what printf returns, and why output may not appear immediately.',
   array['a mismatched format specifier is undefined behavior', '%d for int, %ld for long, %zu for size_t, %p for pointers and %f for double', 'printf returns the number of characters printed or a negative value on error', 'stdout is usually line-buffered on a terminal and fully buffered when redirected', 'fflush(stdout) forces output', 'stderr is unbuffered', 'enable -Wformat warnings'],
   'Should explain the undefined behavior of mismatches and buffering with fflush.'),

  (1, 'void Pointers and NULL', 'medium',
   'What is a void pointer and why can it not be dereferenced directly? Explain how malloc and qsort use void pointers, and what NULL is.',
   array['void * is a generic pointer type', 'it cannot be dereferenced or used in arithmetic in standard C', 'any object pointer converts to void * and back without a cast in C', 'malloc returns void *', 'qsort uses void * to work with any element type', 'NULL is a null pointer constant', 'check pointers against NULL before use'],
   'Should explain why void * is useful and why it cannot be dereferenced.'),

  -- ============ ROUND 2: INTERMEDIATE ============
  (2, 'Dynamic Array Implementation', 'medium',
   'How would you implement a growable array (a simple vector) in C? Describe the struct, the growth strategy with realloc, and how you keep appends efficient.',
   array['struct with a data pointer, size and capacity', 'double the capacity when full', 'realloc into a temporary pointer and check for NULL', 'amortized O(1) append', 'free the memory and set the pointer to NULL', 'provide init, push, get and free functions'],
   'Should describe a correct struct and growth strategy and the safe realloc pattern.'),

  (2, 'Stack Implementation', 'medium',
   'How would you implement a stack in C using an array and using a linked list? Compare the two designs and handle overflow and underflow.',
   array['array-based stack keeps a top index and a capacity', 'linked-list stack pushes and pops at the head', 'push and pop are O(1)', 'check for overflow in the array version and underflow in both', 'peek returns the top without removing it', 'free all nodes in the linked version', 'choose the array for speed and the list for unbounded size'],
   'Should show both designs and handle the error cases.'),

  (2, 'Queue Implementation', 'medium',
   'How would you implement a queue in C? Explain a circular buffer and how you distinguish a full queue from an empty one.',
   array['circular buffer uses head and tail indexes with modulo arithmetic', 'enqueue and dequeue are O(1)', 'full versus empty is ambiguous when head equals tail', 'solve with a count variable or one unused slot', 'a linked-list queue keeps head and tail pointers', 'handle underflow and overflow'],
   'Should explain the circular buffer and the full versus empty problem.'),

  (2, 'Binary Search Tree', 'hard',
   'How would you implement insertion, search and in-order traversal of a binary search tree in C? Explain recursion, memory management and the worst-case complexity.',
   array['node with a key, left and right pointers', 'insert recursively by comparing keys', 'search follows left or right', 'in-order traversal visits keys in sorted order', 'average O(log n), worst case O(n) for a skewed tree', 'free nodes with a post-order traversal', 'self-balancing trees fix the worst case'],
   'Should describe the node, the operations and the complexity including the worst case.'),

  (2, 'Hash Table Basics', 'hard',
   'How does a hash table work, and how would you implement a simple one in C? Discuss the hash function, collisions with chaining, load factor and resizing.',
   array['a hash function maps a key to a bucket index', 'collisions handled with chaining or open addressing', 'average O(1) operations', 'load factor is the number of items divided by the number of buckets', 'resize and rehash when the load factor grows', 'a good hash distributes keys evenly', 'free every chain on cleanup'],
   'Should explain hashing, collision handling and resizing.'),

  (2, 'Bit Fields', 'medium',
   'What are bit fields in C structs? Show a use such as packing flags, and explain portability problems.',
   array['declare members with a width in bits such as unsigned flag : 1', 'saves memory by packing small values', 'layout and bit order are implementation-defined', 'you cannot take the address of a bit field', 'not portable for file formats or network protocols', 'masks and shifts are more portable'],
   'Should show the syntax and explain why bit fields are not portable.'),

  (2, 'Variadic Functions', 'hard',
   'How do variadic functions such as printf work in C? Explain stdarg.h (va_list, va_start, va_arg and va_end) and the dangers.',
   array['declare with an ellipsis after at least one named parameter', 'va_list, va_start, va_arg and va_end', 'the function needs to know the count or types, for example from a format string', 'no type checking of the extra arguments', 'wrong types cause undefined behavior', 'default argument promotions apply', 'compilers can check printf-style formats with attributes'],
   'Should explain the stdarg macros and the lack of type safety.'),

  (2, 'Advanced Macros', 'hard',
   'Explain the stringification (#) and token pasting (##) operators, the do { } while (0) macro idiom, and why macro arguments should be parenthesized and not have side effects.',
   array['# turns an argument into a string literal', '## pastes two tokens together', 'do { ... } while (0) makes a multi-statement macro behave like one statement', 'parenthesize every argument and the whole expression', 'arguments with side effects may be evaluated several times', 'prefer inline functions or const where possible'],
   'Should explain both operators and the do-while idiom with a macro pitfall.'),

  (2, 'inline Functions', 'medium',
   'What does the inline keyword do in C? Compare static inline functions with function-like macros.',
   array['a request to the compiler to substitute the function body', 'avoids call overhead and allows optimization', 'static inline in a header avoids linker conflicts', 'unlike macros it is type checked and evaluates arguments once', 'the compiler may ignore the hint', 'excessive inlining increases code size'],
   'Should explain inline and why it is safer than a macro.'),

  (2, 'restrict and Aliasing', 'hard',
   'What is pointer aliasing, and what does the restrict qualifier promise to the compiler? Why can aliasing block an optimization, and what happens if the promise is false?',
   array['aliasing means two pointers refer to the same memory', 'the compiler must assume writes through one pointer can change the other', 'restrict promises that the object is accessed only through that pointer', 'enables vectorization and reordering', 'violating the promise is undefined behavior', 'memcpy uses restrict while memmove does not', 'use it carefully in performance-critical code'],
   'Should explain aliasing and the contract of restrict, including the consequence of breaking it.'),

  (2, 'Safe Number Parsing', 'medium',
   'Why are atoi and scanf risky for validating numbers? Show how strtol with errno and the end pointer gives safe parsing.',
   array['atoi returns 0 on failure and cannot report errors', 'scanf with %d does not detect overflow reliably', 'strtol returns the value and sets an end pointer', 'set errno to 0 before the call and check ERANGE afterwards', 'check that the end pointer moved and points at the end of the string', 'check the range before narrowing to int'],
   'Should explain the weaknesses of atoi and a correct strtol checking pattern.'),

  (2, 'Static and Shared Libraries', 'medium',
   'What is the difference between static and shared (dynamic) libraries? Explain how they are built and linked, and the trade-offs.',
   array['a static library (.a) is copied into the executable at link time', 'a shared library (.so or .dll) is loaded at run time', 'static gives a self-contained binary, shared saves disk space and allows updates', 'build with ar for static and -fPIC -shared for shared', 'link with -l and -L options', 'LD_LIBRARY_PATH or rpath helps the loader find shared libraries', 'version and ABI compatibility matter'],
   'Should compare both kinds and name the build and link steps.'),

  (2, 'Problem Solving: Implement strstr', 'medium',
   'How would you implement strstr, which finds a substring in a string? Describe the naive approach, its complexity and edge cases.',
   array['loop over each possible start position in the haystack', 'compare the needle character by character', 'O(n * m) worst case for the naive method', 'an empty needle matches at position 0', 'return a pointer to the match or NULL', 'KMP gives O(n + m)', 'avoid reading past the terminating null'],
   'Should give a correct naive algorithm with complexity and edge cases.'),

  (2, 'Problem Solving: Binary Search', 'medium',
   'Write or describe binary search on a sorted array in C. What bugs are common, such as overflow in the midpoint calculation?',
   array['a sorted array is required', 'low and high bounds with mid = low + (high - low) / 2', '(low + high) / 2 can overflow int', 'loop while low <= high', 'return the index or -1', 'O(log n) time and O(1) space', 'beware of off-by-one errors and unsigned indexes'],
   'Should describe a correct algorithm and mention the midpoint overflow.'),

  (2, 'Problem Solving: Rotate an Array', 'medium',
   'How would you rotate an array by k positions in place? Describe the three-reversals method, its complexity and edge cases.',
   array['reverse the whole array', 'reverse the first k elements and then the remaining elements', 'normalize k with k % n', 'O(n) time and O(1) extra space', 'handle an empty array and k equal to 0', 'a temporary array is simpler but uses O(n) space'],
   'Should describe the reversal method with complexity and edge cases.'),

  -- ============ ROUND 3: ADVANCED / JOB ============
  (3, 'Program Memory Layout', 'hard',
   'Describe the memory layout of a running C program: text, data, bss, heap and stack. Where do global variables, static locals, string literals and local variables live?',
   array['the text segment holds code and is usually read-only', 'the initialized data segment holds initialized globals and statics', 'bss holds zero-initialized globals and statics', 'the heap grows with malloc', 'the stack holds local variables and call frames', 'string literals live in read-only data', 'tools such as size and nm show the sections'],
   'Should place each kind of object in the right segment.'),

  (3, 'Stack Frames and Calls', 'hard',
   'What happens on the stack when a function is called? Explain stack frames, return addresses, calling conventions at a high level, and how a stack overflow occurs.',
   array['each call pushes a frame with the return address, saved registers, arguments and locals', 'the calling convention defines which registers and stack slots pass arguments', 'the frame is popped on return', 'deep recursion or large local arrays overflow the stack', 'overwriting the return address is a classic exploit', 'stack canaries and non-executable stacks mitigate attacks', 'ulimit -s shows the stack size'],
   'Should describe a frame and connect it to overflow and security problems.'),

  (3, 'How malloc Works', 'hard',
   'How does malloc work internally at a high level? Explain free lists, splitting and coalescing blocks, fragmentation, and the role of brk and mmap.',
   array['the allocator manages a pool of memory obtained from the OS with brk or mmap', 'free lists track available blocks', 'blocks are split on allocation and coalesced on free', 'headers store block metadata', 'external fragmentation wastes space', 'large allocations often use mmap directly', 'alternatives: arena or pool allocators, jemalloc and tcmalloc'],
   'Should explain the main allocator ideas and fragmentation.'),

  (3, 'Integer Overflow Vulnerabilities', 'hard',
   'Why is malloc(count * size) dangerous? Explain integer overflow leading to a heap overflow and how to check for it, for example with calloc or overflow-checking helpers.',
   array['count * size can wrap around to a small number', 'malloc then succeeds with too little memory', 'later writes overflow the heap buffer', 'check with division or builtins such as __builtin_mul_overflow', 'calloc checks the multiplication internally', 'use size_t and validate untrusted lengths'],
   'Must explain the wraparound leading to a heap overflow and give a safe pattern.'),

  (3, 'Format String Vulnerabilities', 'hard',
   'What is a format string vulnerability, such as calling printf with user input as the format? Explain the risk and the fix.',
   array['printf(user_input) lets the user supply format specifiers', '%x and %p leak stack contents', '%n can write to memory', 'attackers can read or modify memory', 'fix with printf("%s", user_input) or puts', 'enable -Wformat-security', 'never use untrusted strings as formats'],
   'Should explain the attack and the simple fix.'),

  (3, 'Strict Aliasing and Type Punning', 'hard',
   'What is the strict aliasing rule? Why can casting a float pointer to an int pointer to read its bits give wrong results, and what are safe alternatives?',
   array['the compiler may assume objects of different types do not alias', 'reading a float through an int pointer is undefined behavior', 'optimizations can produce surprising results', 'safe alternatives: memcpy into the target type, or a union where the implementation allows it', 'char pointers may alias any type', '-fno-strict-aliasing is a workaround, not a fix'],
   'Should explain the rule and give memcpy as a safe alternative.'),

  (3, 'Warnings and Sanitizers', 'hard',
   'Which compiler flags and tools do you use to catch bugs early in C? Discuss -Wall -Wextra, -fsanitize=address,undefined, static analyzers and fuzzing.',
   array['-Wall -Wextra and -Wpedantic reveal common mistakes', 'treat warnings seriously, optionally with -Werror in CI', 'AddressSanitizer finds memory errors', 'UndefinedBehaviorSanitizer finds undefined behavior', 'static analyzers such as clang-tidy and cppcheck', 'fuzzing finds crashes with unexpected input', 'run tests under sanitizers in CI'],
   'Should name concrete flags and tools and how they fit into a workflow.'),

  (3, 'Signals', 'hard',
   'How do signals work in C? Explain signal handlers, why only async-signal-safe functions may be called inside them, and the use of volatile sig_atomic_t.',
   array['signals notify a process of events such as SIGINT or SIGTERM', 'sigaction is preferred to signal', 'handlers run asynchronously and may interrupt any code', 'only async-signal-safe functions may be called', 'printf and malloc are not safe in handlers', 'set a volatile sig_atomic_t flag and handle it in the main loop', 'handlers should be short'],
   'Should explain the restriction on handler code and the flag pattern.'),

  (3, 'fork, exec and wait', 'hard',
   'Explain how fork, exec and wait work in a Unix-like system. What is a zombie process and how do you avoid it?',
   array['fork creates a child process that copies the parent', 'it returns 0 in the child and the child pid in the parent', 'exec replaces the process image with a new program', 'wait or waitpid collects the exit status', 'a zombie is a finished child that has not been waited for', 'avoid zombies with wait, SIGCHLD handling or a double fork', 'file descriptors are inherited'],
   'Should explain the three calls and zombies with a remedy.'),

  (3, 'TCP Sockets', 'hard',
   'Describe the steps of a TCP server and a TCP client in C using the sockets API. Why must you handle partial reads and writes?',
   array['server: socket, bind, listen, accept, then read and write, then close', 'client: socket, connect, then read and write, then close', 'TCP is a byte stream with no message boundaries', 'read and write may transfer fewer bytes than requested', 'loop until all data is handled', 'convert byte order with htons and htonl', 'check every return value and handle EINTR'],
   'Should list both call sequences and explain partial transfers.'),

  (3, 'System Calls vs stdio', 'hard',
   'Compare open, read and write with fopen, fread and fwrite. Explain buffering, fflush and fsync and when the difference matters.',
   array['open, read and write are system calls using file descriptors', 'stdio adds user-space buffering', 'fread and fwrite make fewer system calls for small operations', 'fflush moves data from the stdio buffer to the kernel', 'fsync forces the kernel to write to disk', 'use system calls for fine control such as sockets and pipes', 'always check return values and partial reads'],
   'Should compare the two layers and explain flush versus sync.'),

  (3, 'Embedded C Practices', 'hard',
   'What practices are important in embedded C programming? Discuss fixed-width types, avoiding dynamic allocation, volatile hardware registers, interrupt handlers and limited resources.',
   array['use fixed-width integer types from stdint.h', 'avoid malloc because of fragmentation and unpredictable timing', 'volatile for memory-mapped registers and variables shared with interrupts', 'keep interrupt handlers short', 'limited RAM and flash, so watch stack depth', 'bit manipulation for registers', 'consider coding standards such as MISRA C'],
   'Should cover several embedded-specific practices with reasons.'),

  (3, 'C11 Atomics', 'hard',
   'What does C11 provide for lock-free programming? Explain _Atomic, atomic operations, memory order and why a plain int counter shared between threads is a bug.',
   array['stdatomic.h and _Atomic types', 'atomic_fetch_add, atomic_load and atomic_store', 'a plain int counter shared by threads is a data race with undefined behavior', 'memory orders such as relaxed, acquire, release and seq_cst', 'the default is sequentially consistent', 'atomics do not replace mutexes for compound invariants'],
   'Must explain why plain shared counters are a bug and the role of atomics.'),

  (3, 'Debugging: Character Literal Size', 'hard',
   'What does sizeof applied to a character literal, such as the letter a written in single quotes, evaluate to in C, and how does that differ from C++? Why?',
   array['in C a character constant has type int', 'so sizeof gives sizeof(int), commonly 4', 'in C++ a character literal has type char', 'so sizeof gives 1', 'this is one of several differences between the languages', 'another difference: C allows implicit conversion from void * to other pointer types, C++ does not'],
   'Must give the correct result for both languages with the reason.'),

  (3, 'Behavioural: Memory Corruption Bug', 'hard',
   'Tell me about a time you tracked down a memory corruption or crash bug in C. How did you find it, what was the cause, and what did you change to prevent it?',
   array['a specific, honest example', 'how the problem was reproduced and isolated', 'tools used such as gdb, Valgrind or sanitizers', 'the root cause, not only the symptom', 'the fix and a regression test', 'what was changed in practice to prevent a repeat', 'lessons learned'],
   'This is a behavioural and technical question. Reward specific, honest detail. A vague answer without a concrete bug should score low.')
) as v(round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'c';