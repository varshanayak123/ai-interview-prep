insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, 2, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  ('OOP Basics', 'medium',
   'Explain the four pillars of object-oriented programming and show how each one is supported in Python.',
   array['encapsulation using naming conventions such as _name and __name', 'inheritance', 'polymorphism through method overriding and duck typing', 'abstraction using the abc module', 'classes and objects'],
   'Should name all four pillars and connect each to a Python feature. Strong answers mention that Python relies on conventions rather than strict private access, and that duck typing supports polymorphism.'),

  ('Classes and Objects', 'medium',
   'What is the role of __init__ and self in a Python class? What is the difference between instance variables and class variables?',
   array['__init__ initializes a new object', 'self refers to the current instance', 'instance variables belong to each object', 'class variables are shared by all instances', 'pitfall of mutable class variables'],
   'Should explain self and __init__ correctly and clearly separate shared class data from per-object data. Bonus for the mutable class variable pitfall.'),

  ('Inheritance', 'medium',
   'How does inheritance work in Python? What does super() do, and what is the method resolution order?',
   array['child class inherits attributes and methods', 'method overriding', 'super() calls the parent implementation', 'multiple inheritance is supported', 'MRO and the __mro__ attribute', 'diamond problem'],
   'Should explain overriding and super(). Strong answers describe how Python decides which method to call with multiple inheritance.'),

  ('Method Types', 'medium',
   'What is the difference between an instance method, a @classmethod and a @staticmethod? When would you use each?',
   array['instance method receives self', 'classmethod receives cls', 'classmethod is useful for alternative constructors', 'staticmethod receives neither self nor cls', 'staticmethod is a utility function grouped in the class'],
   'Should explain what each one receives and give a realistic use case. Bonus for the alternative constructor example.'),

  ('Collections Comparison', 'medium',
   'Compare a list, a set and a dictionary in terms of ordering, duplicates, lookup speed and typical use cases.',
   array['list is ordered and allows duplicates', 'set holds unique items', 'dict stores key-value pairs', 'membership test is O(n) for lists and O(1) on average for sets and dicts', 'dicts keep insertion order in modern Python'],
   'Should compare all three on the stated points. Strong answers connect lookup speed to hashing and choose the right structure for a scenario.'),

  ('Comprehensions', 'medium',
   'What is a list comprehension? Rewrite a loop that squares the even numbers in a list as a comprehension, and explain when a comprehension is not the best choice.',
   array['syntax [expression for item in iterable if condition]', 'example [x * x for x in nums if x % 2 == 0]', 'dict and set comprehensions also exist', 'complex logic hurts readability', 'generator expression saves memory'],
   'Should produce a correct comprehension and give a fair limitation such as readability or memory use. Bonus for mentioning generator expressions.'),

  ('Exception Handling', 'medium',
   'How does exception handling work in Python? Explain try, except, else and finally, and why a bare except is discouraged.',
   array['try holds code that may fail', 'except handles specific exceptions', 'else runs when no exception occurs', 'finally always runs and is used for cleanup', 'bare except hides bugs and catches system exits'],
   'Should explain all four blocks and recommend catching specific exceptions. Strong answers explain why a bare except is dangerous.'),

  ('Custom Exceptions', 'medium',
   'How do you raise your own exceptions and create a custom exception class in Python? Describe a situation where this is useful.',
   array['raise keyword', 'custom class inherits from Exception', 'meaningful class names and messages', 'exception chaining with raise from', 'use case such as input validation or business rules'],
   'Should show how to define and raise a custom exception and explain why it improves error handling over generic exceptions.'),

  ('Function Arguments', 'medium',
   'What are *args and **kwargs? Give an example of when you would use them.',
   array['*args collects extra positional arguments as a tuple', '**kwargs collects keyword arguments as a dict', 'flexible function signatures', 'useful in decorators and wrappers', 'unpacking with * and ** when calling a function'],
   'Should explain both correctly and give a realistic use case. Bonus for mentioning argument order and unpacking.'),

  ('Lambda and Functional Tools', 'medium',
   'What is a lambda function? How do map(), filter() and sorted() with a key work, and when would you prefer a normal function?',
   array['lambda is an anonymous single-expression function', 'map applies a function to every item', 'filter keeps items that pass a test', 'sorted(key=...) customizes sorting', 'a def function is clearer for complex logic'],
   'Should explain lambda and at least two of the three helper functions with examples. Strong answers mention readability trade-offs.'),

  ('Default Arguments', 'hard',
   'Explain the mutable default argument problem in Python. What happens with def add(item, items=[]) and how do you fix it?',
   array['default values are evaluated once when the function is defined', 'the same list is shared across calls', 'fix by using None as the default', 'create a new list inside the function', 'the same applies to dicts and sets'],
   'Must explain why the list persists between calls and give the None-sentinel fix. A strong answer shows the unexpected output.'),

  ('Problem Solving: Strings', 'medium',
   'How would you check whether a string is a palindrome, ignoring case and spaces? Explain your approach and its time complexity.',
   array['normalize by lowercasing and removing non-alphanumeric characters', 'compare with the reversed string using s[::-1]', 'or use two pointers from both ends', 'time complexity O(n)', 'edge cases such as an empty string'],
   'Should give a working approach, state the complexity, and consider edge cases. Bonus for the two-pointer solution with O(1) extra space.'),

  ('Problem Solving: Counting', 'medium',
   'Given a list of words, how would you count how many times each word appears and then find the three most common? Describe at least two approaches.',
   array['dictionary with manual counting or get()', 'collections.Counter', 'most_common(3)', 'sorting items by count', 'time complexity O(n)', 'normalize case and punctuation'],
   'Should give at least two correct approaches. Strong answers mention Counter and handle case or punctuation.'),

  ('File Handling', 'medium',
   'How do you read from and write to a file in Python? Why is the with statement recommended?',
   array['open() with modes r, w and a', 'read, readline and readlines', 'write and writelines', 'with statement is a context manager', 'file is closed automatically even if an error occurs', 'handling FileNotFoundError'],
   'Should cover reading and writing and explain that with guarantees the file is closed. Bonus for mentioning encoding and error handling.'),

  ('Modules and Packages', 'medium',
   'What are modules and packages in Python? Explain the import statement and the purpose of if __name__ == "__main__".',
   array['a module is a .py file', 'a package is a folder of modules', 'import and from import styles', 'standard library and third-party packages installed with pip', 'the __name__ check stops code from running on import', 'virtual environments'],
   'Should define modules and packages and explain the __name__ guard correctly. Bonus for pip and virtual environments.')
) as v(topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'python';