insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, v.round, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  -- ============ ROUND 1: FUNDAMENTALS ============
  (1, 'Python Overview', 'easy',
   'What kind of language is Python? Explain interpreted versus compiled, bytecode, dynamic typing, and why the PEP 8 style guide matters.',
   array['high-level, general-purpose, dynamically typed language', 'source is compiled to bytecode that the interpreter runs', 'interactive shell (REPL) for quick experiments', 'indentation defines blocks', 'PEP 8 gives common style conventions', 'readability is a core design goal'],
   'Should describe the bytecode and interpreter flow and mention dynamic typing and readability. Bonus for PEP 8.'),

  (1, 'Sets', 'easy',
   'What is a set in Python? Explain its properties, common operations such as union, intersection and difference, and when you would use one.',
   array['unordered collection of unique hashable items', 'fast membership test, O(1) on average', 'union |, intersection &, difference -', 'symmetric difference ^', 'removing duplicates from a list', 'empty braces create a dict, not a set', 'frozenset is the immutable version'],
   'Should explain uniqueness and the main set operations with a sensible use case.'),

  (1, 'Slicing', 'easy',
   'How does slicing work for lists and strings? Explain start, stop and step, negative indices, and what happens with an out-of-range slice.',
   array['seq[start:stop:step]', 'stop is exclusive', 'negative indices count from the end', 'seq[::-1] reverses a sequence', 'out-of-range slices do not raise errors', 'slicing a list creates a new list (a shallow copy)', 'a single out-of-range index raises IndexError'],
   'Should explain all three slice parts and negative indices, and contrast slicing with plain indexing errors.'),

  (1, 'Numbers and Floating Point', 'medium',
   'Why does 0.1 + 0.2 not equal 0.3 in Python? How do int, float and Decimal differ, and how should you compare floats and handle money?',
   array['floats use binary floating point and cannot represent some decimals exactly', 'int has arbitrary precision', 'compare floats with math.isclose or a tolerance', 'decimal.Decimal gives exact decimal arithmetic, for example for money', 'round and formatting are for display', 'avoid == for floats'],
   'Must explain the binary representation cause and recommend isclose and Decimal.'),

  (1, 'Boolean Logic', 'medium',
   'How do and, or and not work in Python? Explain short-circuit evaluation and what values and and or actually return.',
   array['and returns the first falsy operand, otherwise the last operand', 'or returns the first truthy operand, otherwise the last operand', 'short-circuiting skips the second operand when the result is known', 'common idiom: value = x or default', 'not always returns a bool', 'chained comparisons such as 0 < x < 10', 'precedence: not, then and, then or'],
   'Should explain that and and or return operands, not only True or False, and describe short-circuiting.'),

  (1, 'Scope and LEGB', 'medium',
   'Explain variable scope in Python using the LEGB rule. What do the global and nonlocal keywords do?',
   array['lookup order: local, enclosing, global, built-in', 'assigning inside a function creates a local variable', 'global declares use of a module-level variable', 'nonlocal refers to a variable in an enclosing function', 'UnboundLocalError when a name is read before it is assigned locally', 'avoid mutable global state'],
   'Should give the LEGB order and explain global and nonlocal with the UnboundLocalError pitfall.'),

  (1, 'range, enumerate and zip', 'easy',
   'What do range(), enumerate() and zip() do? Show how each makes loops cleaner, and say whether range returns a list.',
   array['range produces numbers lazily in Python 3', 'start, stop and step arguments', 'enumerate gives index and value pairs', 'enumerate can start counting from a chosen number', 'zip pairs items from several iterables', 'zip stops at the shortest iterable', 'avoids manual index counters'],
   'Should explain all three helpers with a clear use for each and know range is lazy.'),

  (1, 'String Formatting', 'easy',
   'Compare f-strings, str.format() and the % operator for formatting strings. How do you control decimals and width?',
   array['f-strings are readable and evaluate expressions inline', 'format() uses placeholders and format specs', '% formatting is the older style', 'format spec such as .2f gives two decimals', 'width and alignment options', '!r shows the repr, useful for debugging'],
   'Should compare the three styles and show a format specification.'),

  (1, 'List Methods', 'easy',
   'Explain the differences between append, extend and insert, between remove, pop and del, and between list.sort() and sorted().',
   array['append adds one item at the end', 'extend adds every item of an iterable', 'insert places an item at an index', 'remove deletes by value, pop by index, del by index or slice', 'sort() sorts in place and returns None', 'sorted() returns a new list', 'key and reverse arguments'],
   'Should distinguish each pair correctly. Bonus for knowing that sort returns None.'),

  (1, 'Unpacking', 'medium',
   'What is tuple and list unpacking in Python? Show swapping two variables, extended unpacking with *, and unpacking in a for loop.',
   array['a, b = b, a swaps without a temporary variable', 'the number of targets must match unless * is used', 'first, *rest = items collects the remainder', 'unpacking in loops over pairs or dict.items()', '* and ** unpack arguments in function calls', 'underscore for ignored values'],
   'Should show swapping and starred unpacking and use in loops.'),

  (1, 'Recursion', 'medium',
   'What is recursion? Write or describe a recursive factorial function, explain the base case, and say what happens with very deep recursion in Python.',
   array['a function calls itself with a smaller input', 'the base case stops the recursion', 'each call adds a stack frame', 'RecursionError after the recursion limit, by default about 1000', 'Python does not optimize tail calls', 'iteration can be safer for deep problems'],
   'Should show a correct recursive structure and mention the recursion limit.'),

  (1, 'Built-in Functions', 'easy',
   'Name useful built-in functions such as len, sum, min, max, sorted, any, all, abs and round, and say how any and all behave on an empty list.',
   array['len, sum, min and max work on iterables', 'sorted returns a new sorted list', 'any is True if at least one item is truthy', 'all is True if every item is truthy', 'any of an empty list is False, all of an empty list is True', 'key argument for min, max and sorted'],
   'Should name several built-ins correctly and know the empty-list results for any and all.'),

  (1, 'Common Errors', 'easy',
   'What is the difference between syntax errors, runtime errors and logical errors? Name common built-in exceptions such as TypeError, ValueError, IndexError, KeyError and ZeroDivisionError and what causes each.',
   array['syntax errors stop the program before it runs', 'runtime errors raise exceptions', 'logical errors give wrong results without any error', 'TypeError: wrong type for an operation', 'ValueError: right type but unsuitable value', 'IndexError and KeyError for missing positions or keys', 'read the traceback from the bottom'],
   'Should separate the three error kinds and match the main exceptions to their causes.'),

  (1, 'Argument Passing', 'hard',
   'How are arguments passed to functions in Python? Explain pass by object reference and show the difference between mutating a list argument and reassigning the parameter.',
   array['names are bound to objects', 'the function receives a reference to the same object', 'mutating a mutable argument affects the caller', 'reassigning the parameter only rebinds the local name', 'immutable objects cannot be changed in place', 'it is neither plain pass by value nor pass by reference'],
   'Must show the difference between mutation and rebinding with a clear example.'),

  (1, 'Date and Time', 'medium',
   'How do you work with dates and times in Python? Cover the datetime module, timedelta, formatting and parsing with strftime and strptime, and time zones.',
   array['datetime, date, time and timedelta', 'date arithmetic with timedelta', 'strftime formats to text, strptime parses from text', 'naive versus aware datetimes', 'zoneinfo for time zones', 'store times in UTC and convert for display', 'perf_counter for measuring durations'],
   'Should cover arithmetic, formatting and parsing, and mention time zones.'),

  -- ============ ROUND 2: INTERMEDIATE ============
  (2, 'Iterators and Iterables', 'medium',
   'What is the difference between an iterable and an iterator in Python? Explain __iter__ and __next__, StopIteration, and how a for loop uses them.',
   array['an iterable can return an iterator through __iter__', 'an iterator implements __next__ and raises StopIteration at the end', 'a for loop calls iter() and then next() repeatedly', 'iterators are exhausted after one pass', 'lists are iterables but not iterators', 'generators are a simpler way to build iterators'],
   'Should distinguish the two and describe the loop protocol correctly.'),

  (2, 'Magic Methods', 'medium',
   'What are dunder (magic) methods? Explain __str__ versus __repr__, __eq__, __len__ and __lt__, and how they let your own classes behave like built-in types.',
   array['special methods called by Python syntax and built-in functions', '__str__ is readable output, __repr__ is unambiguous output for debugging', '__eq__ defines equality, and defining it affects hashing', '__len__ supports len()', '__lt__ and related methods enable sorting, functools.total_ordering helps', '__call__ makes objects callable'],
   'Should explain several dunder methods with their purpose, especially __str__ versus __repr__.'),

  (2, 'Properties', 'medium',
   'How do @property, setters and encapsulation work in Python? Why do Python programmers often avoid writing getters and setters for everything?',
   array['@property exposes a method as an attribute', 'a setter can validate assignments', 'a leading underscore marks internal attributes', 'double underscore triggers name mangling', 'start with plain attributes and add a property later without changing callers', 'read-only and computed properties'],
   'Should explain properties and the Python habit of starting with plain attributes.'),

  (2, 'dataclasses and namedtuple', 'medium',
   'Compare regular classes, namedtuple and dataclasses. When would you use a dataclass, and what do frozen and field(default_factory=...) do?',
   array['dataclass generates __init__, __repr__ and __eq__', 'fields are declared with type annotations', 'frozen=True makes instances immutable and hashable', 'default_factory for mutable defaults such as lists', 'namedtuple is an immutable, tuple-like record', 'order=True generates comparison methods'],
   'Should compare the options and explain frozen and default_factory.'),

  (2, 'Context Managers', 'medium',
   'What is a context manager? Explain the with statement, __enter__ and __exit__, and how contextlib.contextmanager lets you write one with a generator.',
   array['with guarantees setup and cleanup', '__enter__ runs on entry, __exit__ on exit even after an exception', 'files and locks are common examples', 'contextlib.contextmanager turns a generator with yield into a context manager', '__exit__ can suppress an exception by returning True', 'use cases: timers, transactions, temporary settings'],
   'Should explain the protocol and show the decorator-based alternative.'),

  (2, 'Sorting and Key Functions', 'medium',
   'How do you sort a list of dictionaries or objects by one or more fields in Python? Explain the key parameter, stability of sorting, reverse, and operator.itemgetter.',
   array['sorted() and list.sort() accept a key function', 'key is called once per element', 'the sort is stable, so equal keys keep their original order', 'sort by several fields with a tuple key', 'reverse=True for descending order', 'operator.itemgetter and attrgetter', 'Timsort, O(n log n)'],
   'Should show a multi-field sort and mention stability.'),

  (2, 'collections Module', 'medium',
   'Describe the collections module: defaultdict, Counter, deque, OrderedDict and ChainMap. Give a practical use for each of the first three.',
   array['defaultdict creates missing values automatically, for example grouping items into lists', 'Counter counts items and offers most_common', 'deque has O(1) appends and pops at both ends', 'OrderedDict remembers order and supports move_to_end', 'ChainMap searches several dicts as one', 'regular dicts keep insertion order in modern Python'],
   'Should explain at least three of the types with realistic uses.'),

  (2, 'Regular Expressions', 'medium',
   'How do regular expressions work in Python? Explain the re module: match versus search, findall, groups, raw strings and the risk of greedy patterns.',
   array['re.search scans the whole string, re.match anchors at the start', 'findall returns all matches', 'groups with parentheses, including named groups', 'raw strings avoid double escaping', 'greedy versus lazy quantifiers', 'compile patterns that are reused', 'regexes are a poor tool for nested formats such as HTML'],
   'Should explain match versus search, groups and greedy matching.'),

  (2, 'JSON and Serialization', 'medium',
   'How do you read and write JSON in Python? Explain json.loads, json.dumps, json.load and json.dump, which types map to JSON, and why you should not unpickle untrusted data.',
   array['loads and dumps work with strings, load and dump with files', 'dict, list, str, int, float, bool and None map to JSON types', 'datetime and set are not serializable by default', 'a default function or custom encoder handles other types', 'pickle can run arbitrary code when loading', 'validate data that comes from outside'],
   'Should cover the four functions and give the pickle security warning.'),

  (2, 'Virtual Environments and pip', 'easy',
   'What is a virtual environment and why do you need one? Explain venv, pip, requirements.txt and how you keep dependencies reproducible.',
   array['isolates dependencies per project', 'python -m venv creates one and you activate it', 'pip install and pip freeze', 'requirements.txt or pyproject.toml lists dependencies', 'pin versions for reproducible builds', 'lock files and tools such as pip-tools or poetry', 'avoid installing project packages globally'],
   'Should explain isolation and a reproducible dependency workflow.'),

  (2, 'Type Hints', 'medium',
   'What are type hints in Python? Do they affect runtime behavior? Explain Optional and generic annotations such as list[str], and how tools like mypy use them.',
   array['annotations describe expected types', 'Python itself does not enforce them at runtime', 'static checkers such as mypy and pyright find bugs early', 'Optional[int] or int | None', 'list[str] and dict[str, int] in modern Python', 'better documentation and editor support', 'gradual typing: add them step by step'],
   'Must state that hints are not enforced at runtime and describe static checkers.'),

  (2, 'Abstract Base Classes', 'medium',
   'What is an abstract base class in Python? Explain the abc module, @abstractmethod, and how this compares with duck typing.',
   array['abc.ABC and @abstractmethod', 'a class with unimplemented abstract methods cannot be instantiated', 'defines a required interface for subclasses', 'duck typing relies on behavior, not declared types', 'Protocol offers structural typing for type checkers', 'use an ABC when you need an enforced contract'],
   'Should explain ABCs and compare them fairly with duck typing.'),

  (2, 'Logging', 'medium',
   'Why use the logging module instead of print? Explain log levels, handlers, formatters and how you would configure logging for an application.',
   array['levels: DEBUG, INFO, WARNING, ERROR, CRITICAL', 'loggers, handlers and formatters', 'configure once at startup and use logging.getLogger(__name__) in modules', 'send logs to files or external systems without changing code', 'include timestamps and context', 'logger.exception records a traceback', 'never log secrets'],
   'Should explain levels and configuration and give reasons to prefer logging over print.'),

  (2, 'Recursion and Memoization', 'hard',
   'How would you compute the nth Fibonacci number? Compare the naive recursive version with memoization using functools.lru_cache and with an iterative version, including time complexity.',
   array['naive recursion is exponential, roughly O(2^n)', 'memoization caches results and gives O(n)', 'functools.lru_cache or functools.cache decorator', 'the iterative version uses O(1) extra space', 'recursion depth limits', 'overlapping subproblems', 'cached arguments must be hashable'],
   'Should give all three approaches with complexities and explain why caching helps.'),

  (2, 'Problem Solving: Balanced Parentheses', 'medium',
   'How would you check whether a string of brackets such as ()[]{} is balanced? Describe the algorithm, its complexity and edge cases.',
   array['use a stack', 'push opening brackets', 'on a closing bracket pop and compare with the matching opening bracket', 'fail if the stack is empty or the pair does not match', 'valid only if the stack is empty at the end', 'O(n) time and O(n) space', 'edge cases: empty string, odd length, other characters'],
   'Should describe the stack algorithm correctly with complexity and edge cases.'),

  -- ============ ROUND 3: ADVANCED / JOB ============
  (3, 'asyncio in Practice', 'hard',
   'How does asyncio work in Python? Explain the event loop, coroutines, await, asyncio.gather and create_task, and what goes wrong if you call blocking code inside a coroutine.',
   array['single-threaded cooperative concurrency', 'coroutines run when awaited or scheduled as tasks', 'await yields control while waiting for I/O', 'gather runs several awaitables concurrently', 'blocking calls such as time.sleep or heavy CPU work freeze the loop', 'run_in_executor or asyncio.to_thread for blocking work', 'handle cancellation and timeouts'],
   'Should explain cooperative scheduling and the blocking-call problem with a fix.'),

  (3, 'MRO and Multiple Inheritance', 'hard',
   'How does Python resolve methods with multiple inheritance? Explain the MRO (C3 linearization), super(), and the diamond problem with a short example.',
   array['the method resolution order decides lookup order', 'C3 linearization keeps the order consistent', 'ClassName.__mro__ shows the order', 'super() follows the MRO, not just the direct parent', 'cooperative inheritance needs every class to call super()', 'the diamond problem and how the MRO handles it', 'mixins are a common use'],
   'Should explain the MRO and what super() really does.'),

  (3, '__slots__ and Memory', 'hard',
   'What does __slots__ do? When does it help, and what are the trade-offs? What other techniques reduce the memory use of millions of small objects?',
   array['objects normally store attributes in a per-instance __dict__', '__slots__ fixes the allowed attributes and removes the dict', 'saves memory and speeds up attribute access slightly', 'cannot add arbitrary attributes, and inheritance needs care', 'alternatives: tuples, namedtuple, dataclass(slots=True), arrays, numpy', 'measure with tracemalloc'],
   'Should explain the mechanism and trade-offs and name at least one alternative.'),

  (3, 'Packaging and Distribution', 'hard',
   'How do you package and distribute a Python library? Explain pyproject.toml, wheels, versioning, publishing to PyPI, and how you would test the package before releasing.',
   array['pyproject.toml describes metadata and the build system', 'build creates a source distribution and a wheel', 'semantic versioning', 'publish with twine or trusted publishing', 'test installation in a clean virtual environment', 'include a license, README and type information', 'automate releases with CI'],
   'Should describe a realistic release process including testing in a clean environment.'),

  (3, 'Building a REST API', 'hard',
   'How would you design and build a REST API in Python with Flask or FastAPI? Cover routing, request validation, status codes, error handling, authentication and testing.',
   array['routes and HTTP methods with correct semantics', 'validate input with pydantic or a schema library', 'proper status codes such as 200, 201, 400, 401 and 404', 'consistent error responses', 'authentication with tokens and password hashing', 'pagination and versioning', 'tests with a test client and separate configuration per environment'],
   'Should cover validation, status codes, errors, authentication and testing.'),

  (3, 'Databases and ORMs', 'hard',
   'How do you work with databases from Python? Compare raw SQL with an ORM such as SQLAlchemy, and explain connection pooling, transactions, parameterized queries and the N+1 problem.',
   array['parameterized queries prevent SQL injection', 'an ORM maps tables to objects and speeds development', 'raw SQL gives control for complex queries', 'connection pooling reuses connections', 'transactions with commit and rollback', 'N+1 queries come from lazy loading and are fixed with joins or eager loading', 'migrations with Alembic'],
   'Should compare the approaches and cover pooling, transactions and N+1.'),

  (3, 'Data Processing with pandas', 'hard',
   'When would you use pandas or NumPy instead of plain Python loops? Explain vectorization, why iterrows is slow, and how you would handle a dataset that is too large for memory.',
   array['vectorized operations run in optimized compiled code', 'avoid row-by-row iteration when a vectorized form exists', 'smaller dtypes and categories save memory', 'read in chunks with chunksize', 'load only the columns you need', 'Parquet files or a database for large data', 'tools such as Polars or Dask for very large data'],
   'Should explain vectorization and give concrete options for large data.'),

  (3, 'Secure Coding', 'hard',
   'Which Python features are dangerous with untrusted input? Discuss eval and exec, pickle, subprocess with shell=True, path traversal, and how you would handle each safely.',
   array['never eval or exec user input', 'pickle can run code on load, use JSON or another safe format', 'subprocess with a list of arguments and shell=False', 'validate and normalize file paths to prevent traversal', 'secrets module for tokens', 'parameterized SQL', 'keep dependencies updated and audited'],
   'Should name the main dangerous features with a safe alternative for each.'),

  (3, 'Debugging: List Multiplication', 'hard',
   'What does this code print and why? grid = [[0] * 3] * 3, then grid[0][0] = 1, then print(grid). How do you create independent rows?',
   array['prints [[1, 0, 0], [1, 0, 0], [1, 0, 0]]', 'multiplying a list repeats references to the same inner list', 'all rows are the same object', 'fix with a list comprehension: [[0] * 3 for _ in range(3)]', 'the inner [0] * 3 is fine because integers are immutable', 'the same trap exists for other mutable objects'],
   'Must give the correct output, explain the shared reference and show the fix.'),

  (3, 'Observability in Production', 'hard',
   'How do you monitor a Python service in production? Discuss structured logging, metrics, tracing, health checks, error reporting and alerting.',
   array['structured logs with request ids and context', 'metrics such as latency, error rate and throughput', 'distributed tracing across services', 'health and readiness endpoints', 'error tracking tools capture exceptions with context', 'alerts on symptoms users feel', 'dashboards and runbooks'],
   'Should cover logs, metrics and traces and how they are used to find and respond to problems.'),

  (3, 'Design Patterns in Python', 'hard',
   'Which design patterns are common in Python, and how does the language change them? Discuss factory, strategy, singleton (modules), observer and decorator, with examples.',
   array['functions are first-class, so strategy is often just passing a function', 'a module is already a singleton', 'factory functions or classmethods as alternative constructors', 'observer through callbacks or event registries', 'the decorator pattern versus Python decorators', 'dependency injection by passing collaborators', 'prefer simple solutions over heavy patterns'],
   'Should show how Python features simplify classic patterns and give examples.'),

  (3, 'Problem Solving: Merge Intervals', 'hard',
   'Given a list of intervals such as [1,3], [2,6], [8,10], how would you merge the overlapping ones? Explain the algorithm, complexity and edge cases.',
   array['sort intervals by start', 'iterate and compare with the last merged interval', 'merge when the start is at most the previous end', 'otherwise append a new interval', 'O(n log n) time because of sorting', 'handle empty input and touching intervals', 'avoid modifying the input unintentionally'],
   'Should describe the sort-and-merge algorithm correctly with complexity.'),

  (3, 'System Design: Rate Limiter', 'hard',
   'How would you implement a rate limiter that allows each user 100 requests per minute? Compare fixed window, sliding window and token bucket approaches, and discuss how it works across several servers.',
   array['a fixed window counter is simple but allows bursts at boundaries', 'a sliding window log or counter is more accurate', 'a token bucket allows controlled bursts', 'keep counters in shared storage such as Redis', 'atomic operations avoid race conditions', 'return status 429 with a Retry-After header', 'clean up old keys to save memory'],
   'Should compare at least two algorithms and address the multi-server case.'),

  (3, 'Code Quality and CI', 'hard',
   'What tools and practices keep a Python codebase healthy? Discuss formatting, linting, type checking, tests with coverage, pre-commit hooks and continuous integration.',
   array['formatters such as black or ruff format', 'linters such as ruff or flake8', 'type checking with mypy or pyright', 'pytest with coverage', 'pre-commit hooks catch issues early', 'CI runs the checks on every pull request', 'code review and small pull requests'],
   'Should name tools in each area and explain how they work together in a workflow.'),

  (3, 'Behavioural: A Hard Bug', 'hard',
   'Tell me about the hardest bug you have fixed in a Python project. How did you find it, what was the cause, and what did you change to stop it happening again?',
   array['a specific, honest example', 'how the bug was reproduced and isolated', 'tools used such as logs, a debugger and tests', 'the root cause, not only the symptom', 'the fix and a regression test', 'what was learned or improved afterwards', 'clear communication of the impact'],
   'This is a behavioural and technical question. Reward specific, honest detail. A vague answer without a concrete bug should score low.')
) as v(round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'python';