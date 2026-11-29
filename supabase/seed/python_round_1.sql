insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, 1, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  ('Data Types', 'easy',
   'What are the main built-in data types in Python? Give an example of each and explain how you can check the type of a value.',
   array['int, float, str, bool', 'list, tuple, dict, set', 'NoneType', 'type() and isinstance()', 'dynamic typing'],
   'Should name the common types with correct examples and mention type() or isinstance(). Bonus for noting that Python is dynamically typed.'),

  ('Variables', 'easy',
   'How does variable assignment work in Python? Do you need to declare a type before using a variable?',
   array['dynamic typing', 'no type declaration needed', 'a name refers to an object', 'reassignment can change the type', 'naming rules'],
   'Should explain that no declaration is needed and that types belong to values, not names. Bonus for mentioning naming conventions.'),

  ('Mutability', 'medium',
   'Explain the difference between mutable and immutable types in Python with examples.',
   array['mutable: list, dict, set', 'immutable: int, str, tuple', 'in-place change vs new object', 'id() to compare identity', 'immutable types can be dictionary keys'],
   'Should give correct examples of both kinds and explain what changes in memory. Strong answers mention the effect on function arguments or dictionary keys.'),

  ('Operators', 'easy',
   'What is the difference between /, // and % in Python? What does 2 ** 3 return?',
   array['/ is true division and returns a float', '// is floor division', '% is the remainder (modulus)', '** is exponentiation, so 2 ** 3 is 8'],
   'All four operators must be explained correctly. Bonus for noting that floor division rounds down, including for negative numbers.'),

  ('Equality vs Identity', 'medium',
   'What is the difference between == and is in Python?',
   array['== compares values', 'is compares object identity', 'id() returns the identity', 'small integer and string caching caveat', 'use is for None checks'],
   'Should clearly separate value equality from identity. Strong answers mention that is None is the recommended check.'),

  ('Control Flow', 'easy',
   'How do if, elif and else work in Python? What role does indentation play?',
   array['conditions are checked in order', 'the first true branch runs and the rest are skipped', 'else is the fallback', 'indentation defines code blocks', 'IndentationError'],
   'Should explain the order of evaluation and that indentation is part of the syntax, not just style.'),

  ('Loops', 'easy',
   'Explain the difference between a for loop and a while loop. When would you choose each?',
   array['for iterates over an iterable', 'while repeats while a condition is true', 'range()', 'risk of infinite loops with while', 'use for when the number of items is known'],
   'Should explain both loops and give a sensible reason to choose each. Bonus for mentioning range() and infinite loop risk.'),

  ('Loop Control', 'easy',
   'What do break, continue and pass do inside a loop?',
   array['break exits the loop immediately', 'continue skips to the next iteration', 'pass is a do-nothing placeholder', 'optional else clause on loops'],
   'Should describe all three correctly. Bonus for knowing that a loop can have an else block.'),

  ('Strings', 'easy',
   'How are strings handled in Python? Are they mutable, and how would you reverse a string?',
   array['strings are immutable', 'indexing and slicing', 'reverse with s[::-1]', 'common methods: upper, split, join', 'f-strings'],
   'Must state that strings are immutable and give a working way to reverse one. Bonus for mentioning common string methods.'),

  ('Lists and Tuples', 'easy',
   'What is the difference between a list and a tuple, and when would you use each?',
   array['list is mutable, tuple is immutable', 'lists use [] and tuples use ()', 'tuples suit fixed data and can be dictionary keys', 'tuples are slightly lighter in memory'],
   'Should explain mutability and give a sensible use case for each.'),

  ('Dictionaries', 'medium',
   'What is a dictionary in Python? How do you add a value, access a value, and safely read a key that may not exist?',
   array['key-value pairs', 'keys must be unique and hashable', 'd[key] raises KeyError if missing', 'get() with a default value', 'the in operator to check keys'],
   'Should cover adding and reading values and a safe way to handle missing keys, such as get() or the in operator.'),

  ('Functions', 'easy',
   'How do you define a function in Python? Explain parameters, default arguments and the return statement.',
   array['def keyword', 'positional and keyword arguments', 'default parameter values', 'return sends a value back', 'no return statement gives None'],
   'Should show or describe the syntax and explain defaults and return values. Bonus for noting that a function without return gives None.'),

  ('Type Conversion', 'medium',
   'How do you convert between data types in Python, for example a string typed by a user into an integer? What can go wrong?',
   array['int(), float(), str(), list()', 'input() always returns a string', 'ValueError for invalid input', 'handle errors with try and except'],
   'Should name conversion functions and recognise that invalid input raises ValueError. Strong answers mention try and except.'),

  ('Truthiness', 'medium',
   'Which values are treated as False in Python? What does None represent?',
   array['False, 0, 0.0, empty string, empty list, empty tuple, empty dict', 'None means no value', 'other values are truthy', 'check None with is None'],
   'Should list the common falsy values and explain None as the absence of a value.'),

  ('Input and Output', 'easy',
   'How do you take input from the user and print output in Python? How do you write comments and docstrings?',
   array['input() returns a string', 'print() with sep and end options', 'f-strings for formatting', '# for comments', 'triple-quoted docstrings'],
   'Should cover input, print and both kinds of documentation. Bonus for mentioning f-strings.')
) as v(topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'python';