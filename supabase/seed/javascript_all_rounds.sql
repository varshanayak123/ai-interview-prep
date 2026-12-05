insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, v.round, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  -- ============ ROUND 1: FUNDAMENTALS ============
  (1, 'JavaScript Basics', 'easy',
   'What is JavaScript and where does it run? How is it different from Java?',
   array['high-level, dynamically typed, just-in-time compiled language', 'runs in browsers and on servers with Node.js', 'single-threaded with an event loop', 'ECMAScript is the standard behind the language', 'JavaScript and Java are unrelated languages', 'prototype-based and multi-paradigm'],
   'Should explain where JavaScript runs and clearly separate it from Java. Bonus for mentioning ECMAScript and the event loop.'),

  (1, 'var, let and const', 'easy',
   'What is the difference between var, let and const? Which would you use by default and why?',
   array['var is function-scoped, let and const are block-scoped', 'const prevents reassignment but not mutation of objects', 'let allows reassignment', 'var is hoisted and initialized as undefined', 'let and const have a temporal dead zone', 'use const by default, let when reassignment is needed'],
   'Should compare scope, reassignment and hoisting and recommend const by default.'),

  (1, 'Data Types', 'easy',
   'What are the data types in JavaScript? How do primitives differ from objects, and what does typeof return for null and for an array?',
   array['primitives: string, number, boolean, null, undefined, symbol, bigint', 'objects include arrays and functions', 'primitives are copied by value, objects by reference', 'typeof null returns object, a historical quirk', 'typeof an array returns object', 'Array.isArray checks for arrays'],
   'Should list the types and explain value versus reference. Bonus for the typeof quirks and Array.isArray.'),

  (1, 'Equality', 'easy',
   'What is the difference between == and === in JavaScript? Why do most style guides recommend ===?',
   array['== performs type coercion before comparing', '=== compares value and type without coercion', 'surprising results such as 0 == false and null == undefined', 'NaN is not equal to itself', 'Object.is for edge cases', 'use === to avoid hidden bugs'],
   'Must explain coercion with at least one example and recommend strict equality.'),

  (1, 'Truthy and Falsy', 'easy',
   'Which values are falsy in JavaScript? Is an empty array truthy? How would you check that an array has items?',
   array['falsy values: false, 0, -0, 0n, empty string, null, undefined, NaN', 'everything else is truthy', 'empty arrays and empty objects are truthy', 'check array.length', 'avoid relying on truthiness when 0 or empty string are valid values'],
   'Should list the falsy values and know that empty arrays are truthy.'),

  (1, 'null vs undefined', 'easy',
   'What is the difference between null and undefined? When does each one appear?',
   array['undefined means a variable has no value assigned', 'null is an intentional empty value', 'missing function arguments and missing properties give undefined', 'functions without return give undefined', 'typeof differs for the two', 'optional chaining and nullish coalescing handle both'],
   'Should distinguish the meaning and give realistic examples of where each appears.'),

  (1, 'Functions', 'easy',
   'What is the difference between a function declaration, a function expression and an arrow function? What are default parameters?',
   array['declarations are hoisted completely', 'expressions are not hoisted as callable values', 'arrow functions have shorter syntax and no own this', 'default parameter values', 'functions are first-class values', 'return value is undefined without return'],
   'Should compare the three forms, with hoisting and this as key differences.'),

  (1, 'Scope', 'medium',
   'Explain global, function and block scope in JavaScript. What is lexical scope and the scope chain?',
   array['global scope available everywhere', 'function scope for var', 'block scope for let and const', 'inner scopes can read outer variables', 'lookup follows the scope chain outward', 'lexical scope is decided by where code is written'],
   'Should explain the three scopes and how variable lookup follows the scope chain.'),

  (1, 'Hoisting', 'medium',
   'What is hoisting? How does it behave for var, function declarations, let and const?',
   array['declarations are processed before code runs', 'var is hoisted and initialized as undefined', 'function declarations are fully hoisted', 'let and const are hoisted but stay in the temporal dead zone', 'accessing them early throws a ReferenceError', 'function expressions are not callable before assignment'],
   'Should describe the behavior for all four cases and mention the temporal dead zone.'),

  (1, 'Arrays', 'easy',
   'How do arrays work in JavaScript? Name common methods for adding, removing, searching and transforming elements, and say which ones modify the original array.',
   array['push, pop, shift and unshift mutate the array', 'slice returns a copy and splice mutates', 'includes, indexOf, find and findIndex search', 'map, filter and reduce return new values', 'sort and reverse mutate', 'arrays are objects with numeric keys'],
   'Should name methods in several groups and know which ones mutate the array.'),

  (1, 'Objects', 'easy',
   'How do you create and use objects in JavaScript? Explain dot versus bracket notation, shorthand properties and object destructuring.',
   array['object literals with key-value pairs', 'dot notation for known names', 'bracket notation for dynamic or unusual keys', 'shorthand properties and methods', 'destructuring extracts properties into variables', 'Object.keys, Object.values and Object.entries'],
   'Should show how to create, read and update objects and use at least destructuring.'),

  (1, 'Strings and Template Literals', 'easy',
   'Are strings mutable in JavaScript? What are template literals and what string methods do you use most often?',
   array['strings are immutable', 'template literals use backticks and interpolation', 'multi-line strings', 'methods such as slice, split, includes, replace, trim and toUpperCase', 'string methods return new strings'],
   'Should state that strings are immutable and explain template literals.'),

  (1, 'Loops', 'easy',
   'Compare for, for...of, for...in and forEach. When should you avoid for...in, and can you break out of forEach?',
   array['classic for loop with an index', 'for...of iterates values of iterables', 'for...in iterates enumerable property keys', 'avoid for...in on arrays', 'forEach cannot be stopped with break', 'use for...of or some and every when you need to exit early'],
   'Should compare the loops correctly and know that forEach cannot be broken out of.'),

  (1, 'Type Coercion', 'medium',
   'What do 5 + "5" and 5 - "5" evaluate to, and why? How can you check for NaN?',
   array['+ with a string concatenates, giving "55"', '- converts operands to numbers, giving 0', 'implicit type coercion', 'NaN is not equal to itself', 'Number.isNaN is the reliable check', 'convert explicitly with Number, parseInt or parseFloat'],
   'Must give both results with the correct explanation and a correct NaN check.'),

  (1, 'Spread, Rest and Destructuring', 'medium',
   'Explain the spread operator, rest parameters and array destructuring with short examples.',
   array['spread expands an iterable into elements', 'copying and merging arrays and objects with spread', 'rest collects remaining arguments into an array', 'array destructuring assigns by position', 'default values in destructuring', 'swapping variables with destructuring'],
   'Should distinguish spread from rest and show destructuring with a realistic example.'),

  -- ============ ROUND 2: INTERMEDIATE ============
  (2, 'Closures', 'medium',
   'What is a closure in JavaScript? Give a practical example and explain a common pitfall with loops.',
   array['a function remembers the variables of its outer scope', 'works even after the outer function has returned', 'uses: private state, counters, function factories, callbacks', 'var in loops shares one variable', 'let creates a new binding per iteration', 'closures can keep memory alive'],
   'Should define closures with a working example and mention the loop pitfall or memory impact.'),

  (2, 'The this Keyword', 'medium',
   'How is the value of this determined in JavaScript? Compare regular functions, methods, arrow functions and strict mode.',
   array['this depends on how a function is called', 'method call: the object before the dot', 'plain function call: undefined in strict mode, global object otherwise', 'arrow functions use this from the surrounding scope', 'new binds this to the new object', 'call, apply and bind set this explicitly'],
   'Should explain that this is decided at call time and the special behavior of arrow functions.'),

  (2, 'call, apply and bind', 'medium',
   'What is the difference between call, apply and bind? When would you use bind?',
   array['call invokes a function with a given this and separate arguments', 'apply takes arguments as an array', 'bind returns a new function with this fixed', 'use bind for callbacks and event handlers that lose this', 'partial application with bind'],
   'Should distinguish all three and give a realistic use for bind.'),

  (2, 'Prototypes and Inheritance', 'medium',
   'Explain prototypal inheritance in JavaScript. What is the prototype chain and how do objects find properties?',
   array['every object has an internal prototype link', 'property lookup walks up the prototype chain', 'Object.create and constructor functions', 'prototype property on functions versus the prototype of an instance', 'hasOwnProperty', 'chain ends at null'],
   'Should explain lookup along the chain and the difference from classical inheritance.'),

  (2, 'ES6 Classes', 'medium',
   'How do ES6 classes work? Are they different from prototypes? Explain extends, super, static members and private fields.',
   array['class syntax is built on prototypes', 'constructor method', 'extends and super for inheritance', 'static methods belong to the class', 'private fields with the # prefix', 'getters and setters', 'classes are not hoisted like functions'],
   'Should explain that classes are syntax over prototypes and cover extends, super and one more feature.'),

  (2, 'Promises', 'medium',
   'What is a Promise? Explain its states, how then, catch and finally work, and how promise chaining avoids callback hell.',
   array['states: pending, fulfilled, rejected', 'then handles success and returns a new promise', 'catch handles errors anywhere earlier in the chain', 'finally runs in both cases', 'chaining flattens nested callbacks', 'returning a promise inside then waits for it'],
   'Should explain the states and chaining, including error propagation.'),

  (2, 'async and await', 'medium',
   'What do async and await do? How do you handle errors, and how would you run several requests in parallel instead of one after another?',
   array['async functions always return a promise', 'await pauses the function until the promise settles', 'syntactic sugar over promises', 'try and catch for error handling', 'await in sequence makes requests run one by one', 'Promise.all runs requests in parallel'],
   'Should explain both keywords, error handling and the parallel versus sequential difference.'),

  (2, 'Event Loop', 'hard',
   'Explain how the JavaScript event loop works. What are the call stack, the task queue and the microtask queue, and why does a promise callback run before setTimeout with zero delay?',
   array['JavaScript runs one thing at a time on the call stack', 'asynchronous work is handled by the environment (browser or Node)', 'callbacks wait in queues', 'microtasks such as promise callbacks run before the next task', 'setTimeout callbacks are tasks', 'the event loop moves work to the stack when it is empty'],
   'Should describe the stack, both queues and why microtasks run first.'),

  (2, 'map, filter and reduce', 'medium',
   'Explain map, filter and reduce. Show how you would use them to total the prices of in-stock items in a list of products.',
   array['map transforms each element into a new array', 'filter keeps elements that pass a test', 'reduce combines elements into a single value', 'none of them mutate the original array', 'chaining filter, map and reduce', 'initial value for reduce'],
   'Should explain all three correctly and produce a sensible chained solution.'),

  (2, 'Shallow and Deep Copy', 'medium',
   'What is the difference between a shallow copy and a deep copy of an object? How can you make each in JavaScript, and what are the limits of JSON.parse(JSON.stringify(obj))?',
   array['shallow copy duplicates only the top level', 'spread and Object.assign make shallow copies', 'nested objects stay shared', 'structuredClone makes a deep copy', 'JSON approach loses functions, undefined, Dates and fails on circular references', 'libraries such as lodash cloneDeep'],
   'Should distinguish the two and name at least one reliable deep copy method with the JSON limitations.'),

  (2, 'DOM Events', 'medium',
   'Explain event bubbling and capturing in the DOM. What is event delegation and why is it useful?',
   array['events travel through capture, target and bubble phases', 'bubbling moves from the target up to ancestors', 'addEventListener and its capture option', 'stopPropagation and preventDefault', 'delegation attaches one listener to a parent and uses event.target', 'works for dynamically added elements and saves memory'],
   'Should explain the phases and give delegation as a practical pattern.'),

  (2, 'Error Handling', 'medium',
   'How do you handle errors in JavaScript? Cover try, catch, finally, throwing errors, custom errors, and errors inside promises and async functions.',
   array['try, catch and finally', 'throw new Error with a message', 'custom error classes extending Error', 'promise rejections handled with catch', 'async functions need try and catch around await', 'unhandled rejections can crash Node', 'do not swallow errors silently'],
   'Should cover synchronous and asynchronous error handling.'),

  (2, 'Modules', 'medium',
   'What are JavaScript modules? Compare ES modules (import and export) with CommonJS (require), and default versus named exports.',
   array['modules split code into files with their own scope', 'ES modules use import and export and are static', 'CommonJS uses require and module.exports', 'default export versus named exports', 'benefits: reuse, organization, avoiding globals', 'bundlers and tree shaking'],
   'Should compare both systems and the two export styles.'),

  (2, 'Debounce and Throttle', 'hard',
   'What is the difference between debouncing and throttling? Give a use case for each and describe how to write a debounce function.',
   array['debounce waits until calls stop for a delay', 'throttle runs at most once per time interval', 'debounce suits search boxes and resize end', 'throttle suits scroll and mouse move handlers', 'implementation uses a closure and setTimeout with clearTimeout', 'preserve this and arguments'],
   'Should distinguish the two with use cases and describe a correct closure-based debounce.'),

  (2, 'Problem Solving: Remove Duplicates', 'medium',
   'How would you remove duplicate values from an array? Describe at least two approaches and their time complexity.',
   array['Set: Array.from(new Set(arr)) or spread, O(n)', 'filter with indexOf is O(n squared)', 'reduce with a lookup object or Map', 'preserve the original order', 'objects need a key or custom comparison', 'edge cases such as NaN and mixed types'],
   'Should give two correct approaches with complexities.'),

  -- ============ ROUND 3: ADVANCED / JOB ============
  (3, 'Event Loop Output Order', 'hard',
   'What is the output order of this code, and why? console.log("A"); setTimeout(() => console.log("B"), 0); Promise.resolve().then(() => console.log("C")); console.log("D");',
   array['output is A, D, C, B', 'synchronous code runs first', 'promise callbacks go to the microtask queue', 'setTimeout callbacks go to the task queue', 'microtasks run before the next task', 'zero delay does not mean immediate'],
   'Must give the correct order and explain microtasks versus tasks.'),

  (3, 'Closure Loop Bug', 'hard',
   'What does this code print, and how would you fix it? for (var i = 0; i < 3; i++) { setTimeout(() => console.log(i), 0); }',
   array['prints 3 three times', 'var is function-scoped so all callbacks share one i', 'the loop finishes before the callbacks run', 'fix with let for a new binding per iteration', 'or an immediately invoked function or passing i as an argument'],
   'Must give the correct output, the shared variable explanation and at least one fix.'),

  (3, 'Promise Combinators', 'hard',
   'Compare Promise.all, Promise.allSettled, Promise.race and Promise.any. When would you use each, and how would you limit concurrency when making hundreds of requests?',
   array['all rejects as soon as one promise rejects', 'allSettled waits for all and reports each result', 'race settles with the first settled promise', 'any resolves with the first fulfilled promise', 'concurrency limiting with batches or a pool', 'avoid overloading servers and hitting rate limits'],
   'Should compare all four correctly and describe a practical approach for limiting concurrency.'),

  (3, 'Memory Leaks', 'hard',
   'How can memory leaks happen in JavaScript applications even though there is garbage collection? How would you find one in a browser?',
   array['unintended global variables', 'forgotten timers and intervals', 'event listeners that are never removed', 'closures that keep large objects alive', 'detached DOM nodes still referenced', 'growing caches or arrays', 'Chrome DevTools heap snapshots and the performance tab'],
   'Should give several realistic causes and a concrete way to investigate with browser tools.'),

  (3, 'Front-end Performance', 'hard',
   'A web page feels slow and janky. How would you diagnose and improve its performance?',
   array['measure first with DevTools performance panel and Lighthouse', 'reduce bundle size with code splitting and lazy loading', 'avoid layout thrashing and unnecessary reflows', 'debounce or throttle handlers', 'virtualize long lists', 'optimize images and caching', 'memoize expensive work'],
   'Should start with measurement and cover loading and runtime performance with concrete techniques.'),

  (3, 'Web Security', 'hard',
   'What are XSS and CSRF attacks? How do you protect a JavaScript web application against them?',
   array['XSS injects malicious script into a page', 'escape or sanitize user content and avoid innerHTML with untrusted data', 'Content Security Policy', 'CSRF tricks a logged-in user browser into sending unwanted requests', 'SameSite cookies and CSRF tokens', 'httpOnly and secure cookies', 'never trust client-side validation alone'],
   'Should explain both attacks and give at least two practical defenses for each.'),

  (3, 'Browser Storage', 'hard',
   'Compare cookies, localStorage, sessionStorage and IndexedDB. Where would you store an authentication token, and why?',
   array['cookies are sent with every request and can be httpOnly', 'localStorage persists and is readable by any script on the page', 'sessionStorage lasts for the tab session', 'IndexedDB stores large structured data', 'tokens in localStorage are exposed to XSS', 'httpOnly secure cookies are safer for sessions', 'storage size limits and sync behavior'],
   'Should compare the four options and give a reasoned, security-aware answer about tokens.'),

  (3, 'Fetch and Network Errors', 'hard',
   'How does the fetch API handle HTTP errors? Explain response.ok, aborting requests, timeouts and how you would handle a failed request in a real application.',
   array['fetch only rejects on network failure, not on HTTP 404 or 500', 'check response.ok or response.status', 'parse the body with response.json', 'AbortController to cancel or time out requests', 'retry with backoff for temporary failures', 'show useful error states to the user'],
   'Must state that fetch does not reject on HTTP error codes and describe a sound error handling approach.'),

  (3, 'CORS', 'hard',
   'What is CORS and why do browsers enforce it? What is a preflight request, and how do you fix a CORS error?',
   array['same-origin policy restricts cross-origin requests from scripts', 'the server must allow the origin with Access-Control headers', 'preflight OPTIONS request for non-simple requests', 'credentials require specific headers and a non-wildcard origin', 'fix on the server, not by disabling browser security', 'a proxy can be used in development'],
   'Should explain the purpose, the preflight and that the fix belongs on the server.'),

  (3, 'Node.js Architecture', 'hard',
   'How does Node.js handle many connections with a single thread? When is Node.js a poor choice, and how can you handle CPU-heavy work?',
   array['event-driven, non-blocking I/O', 'event loop with libuv and a thread pool for some operations', 'good for I/O-bound services', 'CPU-heavy tasks block the event loop', 'worker threads, child processes or separate services', 'streams for large data'],
   'Should explain non-blocking I/O and the CPU-bound weakness with a realistic solution.'),

  (3, 'Memoization', 'hard',
   'What is memoization? Write or describe a memoize function and explain its limitations.',
   array['cache the result of a function for given arguments', 'higher-order function using a closure and a Map', 'build a cache key from the arguments', 'works for pure functions', 'cache growth can leak memory', 'key creation cost and objects as arguments', 'invalidation or size limits'],
   'Should describe a working implementation and name realistic limitations such as purity and memory growth.'),

  (3, 'Immutability', 'hard',
   'Why is immutability important when managing application state in the front end? How do you update nested objects and arrays without mutating them?',
   array['mutation causes hard-to-track bugs and missed updates', 'frameworks detect changes by reference comparison', 'spread operator for objects and arrays', 'map, filter and slice instead of push and splice', 'update nested levels by copying each level', 'Object.freeze is shallow', 'libraries such as Immer'],
   'Should explain why it matters and show correct non-mutating updates for nested data.'),

  (3, 'Debugging: sort and Floating Point', 'hard',
   'What does [10, 9, 1].sort() return, and what does 0.1 + 0.2 === 0.3 evaluate to? Explain both results and how to fix them.',
   array['default sort converts elements to strings, giving [1, 10, 9]', 'pass a comparator such as (a, b) => a - b', '0.1 + 0.2 is not exactly 0.3 because of binary floating point', 'the comparison is false', 'compare with a tolerance such as Number.EPSILON or work in integers', 'toFixed rounds for display only'],
   'Must give both correct results with explanations and a fix for each.'),

  (3, 'Testing JavaScript', 'hard',
   'How do you test JavaScript code? Explain unit tests, mocking, and how you would test a function that calls an API and returns a promise.',
   array['frameworks such as Jest or Vitest', 'arrange, act and assert', 'mock fetch or the API module so tests are fast and deterministic', 'test async code with async and await or returned promises', 'test failure cases and edge cases', 'testing pyramid: unit, integration and end-to-end tests'],
   'Should explain mocking of external calls and testing of both success and failure cases.'),

  (3, 'Project Discussion', 'hard',
   'Tell me about a JavaScript project you built. What was the hardest technical problem, how did you solve it, and what would you improve?',
   array['clear description of the project and your role', 'a specific technical challenge', 'reasoning behind the solution', 'tools and libraries chosen and why', 'result or outcome', 'honest reflection and lessons learned'],
   'This is a behavioural and technical question. Reward specific, honest detail. A vague answer without a concrete problem should score low.')
) as v(round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'javascript';