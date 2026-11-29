insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, 3, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  ('Decorators', 'hard',
   'What are decorators in Python? Write or describe a decorator that measures how long a function takes to run.',
   array['functions are first-class objects', 'a decorator takes a function and returns a wrapper', '@ syntax is shorthand', 'functools.wraps keeps the original metadata', 'wrapper uses *args and **kwargs', 'time.perf_counter for timing'],
   'Should explain the wrapper idea and show or describe a timing decorator. Strong answers mention functools.wraps and real uses such as logging, caching or authentication.'),

  ('Generators', 'hard',
   'Explain generators and the yield keyword. How do generators differ from lists, and when would you use one?',
   array['yield produces values one at a time and pauses the function', 'a generator function returns an iterator', 'memory efficient for large or infinite data', 'can be consumed only once', 'generator expressions', 'next()'],
   'Should explain lazy evaluation and the memory benefit with a realistic use case such as reading a large file.'),

  ('Concurrency and the GIL', 'hard',
   'What is the Global Interpreter Lock (GIL)? How does it affect multithreading, and how would you speed up CPU-bound versus I/O-bound programs?',
   array['in CPython only one thread runs Python bytecode at a time', 'threads still help I/O-bound work', 'multiprocessing for CPU-bound work', 'asyncio for high-concurrency I/O', 'separate processes avoid the GIL'],
   'Should explain what the GIL is and give the correct tool for CPU-bound and I/O-bound cases. A weak answer claims threads speed up CPU-heavy code.'),

  ('Memory Management', 'hard',
   'How does memory management work in Python? Explain reference counting and garbage collection, and describe what a memory leak could look like in a Python program.',
   array['reference counting frees objects when the count reaches zero', 'cyclic garbage collector handles reference cycles', 'del removes a reference, not the object itself', 'weak references', 'leaks from global caches or lingering references', 'tools such as tracemalloc'],
   'Should explain both reference counting and the cycle collector and give a realistic leak example.'),

  ('Shallow vs Deep Copy', 'hard',
   'Explain shallow copy versus deep copy in Python. Show a case where a shallow copy causes a surprising bug.',
   array['assignment copies a reference, not the object', 'copy.copy creates a shallow copy', 'nested objects are shared in a shallow copy', 'copy.deepcopy copies recursively', 'example with a list of lists', 'slicing a list is a shallow copy'],
   'Must demonstrate the shared nested object problem and name deepcopy as the fix.'),

  ('Large Data Handling', 'hard',
   'You must process a 5 GB CSV file and compute summary statistics. How would you design this so the program does not run out of memory?',
   array['read in streams or chunks instead of loading everything', 'csv module or iterating line by line', 'pandas read_csv with chunksize', 'update running totals incrementally', 'use generators', 'consider a database or a background job for very large work'],
   'Should avoid loading the whole file and describe incremental aggregation. Strong answers mention chunked reading and a practical deployment concern.'),

  ('Configuration and Secrets', 'hard',
   'How would you manage configuration and secrets such as API keys and database passwords in a Python application that runs in both development and production?',
   array['never hardcode secrets in source code', 'environment variables', '.env files kept out of version control', 'secret managers in production', 'separate configuration per environment', 'rotate leaked keys'],
   'Should reject hardcoding and describe a realistic setup for both environments. Bonus for mentioning .gitignore and key rotation.'),

  ('Performance Debugging', 'hard',
   'A Python script works on small inputs but becomes very slow with 100,000 records. How would you find and fix the bottleneck?',
   array['profile before optimizing using cProfile or timeit', 'identify hot spots', 'check algorithm complexity such as list membership versus set', 'build strings with join instead of repeated concatenation', 'caching with functools.lru_cache', 'avoid repeated database or file calls'],
   'Should start with measurement, not guessing, then give concrete fixes. A weak answer jumps to rewriting code without profiling.'),

  ('Debugging Closures', 'hard',
   'What will this code print, and why? funcs = [lambda: i for i in range(3)] then print([f() for f in funcs]). How would you fix it?',
   array['prints [2, 2, 2]', 'closures capture the variable, not its value', 'late binding', 'i is 2 after the loop ends', 'fix with a default argument such as lambda i=i: i or functools.partial'],
   'Must give the correct output and explain late binding. Strong answers provide a working fix.'),

  ('Debugging in Production', 'hard',
   'Your program raises AttributeError: NoneType object has no attribute x in production but never on your laptop. How would you investigate it?',
   array['read the traceback to find the failing line', 'find which call returned None', 'common causes such as a missing return, dict.get, or list.sort() returning None', 'reproduce using production-like data', 'add logging', 'add guards and tests', 'type hints and static checking'],
   'Should show a systematic approach: traceback, find the source of None, reproduce, fix, and add a test. A weak answer only says to add a try and except.'),

  ('Problem Solving: Two Sum', 'hard',
   'How would you find two numbers in a list that add up to a given target? Compare a brute-force solution with an optimized one and state the time complexity of each.',
   array['brute force with nested loops is O(n squared)', 'hash map of seen values and complements', 'optimized solution is O(n) time and O(n) space', 'handle using the same element twice', 'return indices or values', 'edge cases'],
   'Should present both solutions with correct complexities. Strong answers consider duplicates and edge cases.'),

  ('Problem Solving: LRU Cache', 'hard',
   'Design an LRU (least recently used) cache in Python. Which data structures would you use, and how could you do it with the standard library?',
   array['needs O(1) get and put', 'hash map plus doubly linked list', 'collections.OrderedDict with move_to_end and popitem', 'functools.lru_cache decorator', 'evict the least recently used item at capacity', 'thread safety'],
   'Should explain how O(1) operations are achieved and name an implementation. Bonus for mentioning functools.lru_cache and thread safety.'),

  ('Concurrency Choices', 'hard',
   'Explain the difference between threading, multiprocessing and asyncio. Which would you choose for downloading 500 web pages, and why?',
   array['threading shares memory and suits I/O-bound work', 'multiprocessing uses separate processes for CPU-bound work', 'asyncio uses an event loop with async and await', 'downloading pages is I/O-bound', 'thread pool or asyncio with aiohttp', 'timeouts, retries and rate limiting'],
   'Should classify the task as I/O-bound and choose threads or asyncio with justification. Strong answers mention timeouts and rate limits.'),

  ('Testing', 'hard',
   'How do you test Python code? Explain unit tests, fixtures and mocking, and how you would test a function that calls an external API.',
   array['pytest or unittest', 'arrange, act, assert structure', 'fixtures for setup', 'unittest.mock or patch to fake the API', 'avoid real network calls in unit tests', 'test edge cases and failures', 'continuous integration'],
   'Should explain mocking an external dependency and testing failure cases, not only the happy path.'),

  ('Project Discussion', 'hard',
   'Tell me about a Python project you built. What was the hardest technical problem you faced, how did you solve it, and what would you do differently?',
   array['clear description of the project and its purpose', 'a specific technical challenge', 'reasoning behind the solution', 'tools and libraries chosen and why', 'result or outcome', 'honest reflection and lessons learned'],
   'This is a behavioural and technical question. Reward specific, honest detail and clear structure. A vague answer without a concrete problem should score low.')
) as v(topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'python';