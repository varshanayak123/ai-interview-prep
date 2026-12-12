insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, v.round, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  -- ============ ROUND 1: FUNDAMENTALS ============
  (1, 'Running JavaScript', 'easy',
   'Where can JavaScript run, and how do you run it? Explain the browser console, the script tag with defer and async, and running a file with Node.js.',
   array['JavaScript runs in browsers and in Node.js', 'the browser console lets you try code quickly', 'a script tag loads code into a page', 'defer runs the script after the HTML is parsed, in order', 'async runs the script as soon as it is downloaded, in any order', 'node file.js runs a script outside the browser', 'placing scripts at the end of the body is the older approach'],
   'Should explain at least two environments and the difference between defer and async.'),

  (1, 'Optional Chaining and Nullish Coalescing', 'medium',
   'What do the optional chaining operator (?.) and the nullish coalescing operator (??) do? Show how they prevent errors when reading nested data and how ?? differs from ||.',
   array['?. stops and returns undefined if a value is null or undefined', 'works for properties, method calls and array indexes', '?? returns the right side only when the left is null or undefined', '|| returns the right side for any falsy value including 0 and an empty string', 'avoids TypeError when reading a property of undefined', 'combine them for default values', '??= assigns only when the value is null or undefined'],
   'Must explain the difference between ?? and || with an example.'),

  (1, 'Numbers and Math', 'easy',
   'How does the number type work in JavaScript? Explain NaN, Infinity, Number methods such as toFixed and Number.isInteger, parseInt versus Number, BigInt, and the Math object.',
   array['all regular numbers are 64-bit floating point', 'NaN means not a number and is not equal to itself', 'Infinity from division by zero', 'Number("12px") gives NaN while parseInt("12px") gives 12', 'toFixed returns a string', 'BigInt for integers beyond the safe range', 'Number.MAX_SAFE_INTEGER', 'Math.round, floor, ceil, max, min and random'],
   'Should explain NaN and the floating point nature of numbers and the difference between Number and parseInt.'),

  (1, 'Common String Methods', 'easy',
   'Name the string methods you use most often, such as slice, substring, split, includes, startsWith, replace, trim, padStart and repeat, and say how replace differs from replaceAll.',
   array['strings are immutable, methods return new strings', 'slice and substring extract parts', 'split turns a string into an array and join does the reverse', 'includes, startsWith and endsWith test content', 'replace changes only the first match for a string pattern, replaceAll changes all', 'trim removes surrounding whitespace', 'padStart and padEnd for formatting', 'toLowerCase and toUpperCase'],
   'Should name several methods correctly and explain replace versus replaceAll.'),

  (1, 'Searching Arrays', 'easy',
   'Compare find, findIndex, indexOf, includes, some and every on arrays. What does each return when nothing matches, and why is includes better than indexOf for NaN?',
   array['find returns the first matching element or undefined', 'findIndex returns the index or -1', 'indexOf returns -1 when not found', 'includes returns true or false', 'some returns true if any element passes', 'every returns true if all elements pass, and true for an empty array', 'includes can find NaN but indexOf cannot'],
   'Should give the return values for the no-match case and the NaN detail.'),

  (1, 'JSON', 'easy',
   'What is JSON? Explain JSON.stringify and JSON.parse, which values cannot be represented in JSON, and what error you can expect when parsing invalid text.',
   array['JSON is a text format for data exchange', 'JSON.stringify converts a value to a string and JSON.parse converts it back', 'functions and undefined are dropped by stringify', 'Date becomes a string and loses its type', 'keys must be double-quoted strings', 'JSON.parse throws SyntaxError on invalid input', 'wrap parsing of external data in try and catch', 'the replacer and reviver arguments'],
   'Should explain both functions, limitations and error handling.'),

  (1, 'Dates', 'medium',
   'How does the Date object work in JavaScript? Explain creating dates, the zero-based month, time zones, ISO strings, and why date handling is a common source of bugs.',
   array['new Date() creates the current date and time', 'months are zero-based, January is 0', 'getTime returns milliseconds since 1970 in UTC', 'toISOString gives a UTC string', 'parsing non-ISO strings is inconsistent', 'local time versus UTC causes bugs', 'Intl.DateTimeFormat or libraries help with formatting', 'dates are mutable objects'],
   'Should mention the zero-based month and time zone problems.'),

  (1, 'Callbacks and Higher-Order Functions', 'medium',
   'What is a callback? What is a higher-order function? Show how forEach, map and a function that returns another function are examples of these ideas.',
   array['functions are values that can be passed and returned', 'a callback is a function passed to another function to be called later', 'a higher-order function takes or returns functions', 'array methods such as map and forEach take callbacks', 'synchronous versus asynchronous callbacks', 'a function that returns a function creates a closure', 'callback nesting can become hard to read'],
   'Should define both terms and give clear examples.'),

  (1, 'Checking Types', 'medium',
   'How do you check the type of a value in JavaScript? Compare typeof, instanceof, Array.isArray, Number.isInteger and Object.prototype.toString, and mention the typeof null quirk.',
   array['typeof returns a string such as number or string', 'typeof null returns object, a historical quirk', 'typeof of a function is function', 'Array.isArray detects arrays', 'instanceof checks the prototype chain', 'Number.isInteger and Number.isNaN', 'Object.prototype.toString.call gives a detailed tag', 'instanceof can fail across frames or realms'],
   'Should compare several checks and mention the null and array cases.'),

  (1, 'Map and Set', 'medium',
   'What are Map and Set in JavaScript? Compare Map with a plain object, and Set with an array, and say when WeakMap is useful.',
   array['Map stores key-value pairs with any type of key', 'Map keeps insertion order and has a size property', 'objects only use strings and symbols as keys', 'Set stores unique values', 'Set offers fast has checks', 'converting an array to a Set removes duplicates', 'WeakMap holds keys weakly so they can be garbage collected', 'iteration with for...of'],
   'Should compare the structures and give a use case for each.'),

  (1, 'Strict Mode and Linting', 'easy',
   'What does "use strict" do? Explain what it changes, whether modules use it automatically, and what a linter such as ESLint adds.',
   array['strict mode turns silent mistakes into errors', 'assigning to an undeclared variable throws', 'this is undefined in plain function calls', 'duplicate parameter names are not allowed', 'ES modules and classes are strict automatically', 'ESLint finds style problems and likely bugs', 'a formatter such as Prettier keeps code style consistent'],
   'Should explain at least two effects of strict mode and the role of a linter.'),

  (1, 'Debugging Basics', 'easy',
   'How do you debug JavaScript in the browser? Cover console.log and its variants, breakpoints, the debugger statement, the call stack and the network tab.',
   array['console.log, console.error, console.table and console.dir', 'breakpoints pause execution in the Sources panel', 'the debugger statement', 'step over, step into and step out', 'inspect variables and the call stack', 'the network tab shows requests and responses', 'read the error message and stack trace first'],
   'Should describe a practical debugging workflow beyond only console.log.'),

  (1, 'DOM Basics', 'medium',
   'What is the DOM? Show how to select elements with querySelector, change text and attributes, create and add elements, and explain the difference between textContent and innerHTML.',
   array['the DOM is a tree representation of the page', 'querySelector and querySelectorAll', 'textContent sets plain text and is safe', 'innerHTML parses HTML and can introduce XSS with untrusted data', 'createElement and appendChild', 'classList and setAttribute', 'changing the DOM causes the browser to update the page'],
   'Should show selecting and modifying elements and the security difference between textContent and innerHTML.'),

  (1, 'Conditionals and switch', 'easy',
   'Compare if-else chains, the ternary operator and switch in JavaScript. What is fall-through, and what comparison does switch use?',
   array['if-else for general conditions', 'ternary for simple value choices', 'switch compares with strict equality', 'without break execution falls through to the next case', 'default case', 'nested ternaries hurt readability', 'early returns can replace deep nesting'],
   'Should compare the constructs and explain fall-through and strict comparison.'),

  (1, 'Object Methods', 'medium',
   'How do you work with object properties? Explain Object.keys, values and entries, Object.assign, the in operator, hasOwn, delete, and Object.freeze.',
   array['Object.keys, values and entries list own enumerable properties', 'Object.entries pairs with destructuring in loops', 'Object.assign and spread copy properties shallowly', 'the in operator also checks the prototype chain', 'Object.hasOwn checks own properties only', 'delete removes a property', 'Object.freeze makes an object shallowly immutable'],
   'Should explain several methods and the difference between in and hasOwn.'),

  -- ============ ROUND 2: INTERMEDIATE ============
  (2, 'Generators and Iterators', 'hard',
   'What is a generator function in JavaScript? Explain function*, yield, how next() works, and give a use case such as an infinite sequence or lazy pagination.',
   array['function* returns an iterator', 'yield pauses and returns a value', 'next resumes execution and can pass a value in', 'the iterator protocol: next returns value and done', 'generators are lazy and save memory', 'iterables work with for...of and spread', 'async generators with for await...of'],
   'Should explain pausing and resuming with a realistic use case.'),

  (2, 'Getters, Setters and Property Descriptors', 'hard',
   'What are getters and setters in JavaScript? Explain Object.defineProperty and the attributes writable, enumerable and configurable.',
   array['get and set define computed or validated properties', 'accessor properties versus data properties', 'Object.defineProperty sets property attributes', 'writable controls assignment', 'enumerable controls appearance in loops and keys', 'configurable controls deleting and redefining', 'Object.freeze and seal use these attributes'],
   'Should explain accessors and the three descriptor attributes.'),

  (2, 'Currying and Composition', 'hard',
   'What are currying and function composition? Write or describe a curried add function and a compose function, and say when these patterns are useful.',
   array['currying turns f(a, b) into f(a)(b)', 'partial application fixes some arguments', 'composition combines functions so the output of one feeds the next', 'compose(f, g)(x) is f(g(x)), pipe goes left to right', 'implemented with closures and reduce', 'useful for reusable, testable small functions', 'readability can suffer when overused'],
   'Should explain both ideas with a small example.'),

  (2, 'Timers', 'medium',
   'How do setTimeout, setInterval and requestAnimationFrame work? Explain why timer delays are not exact, how to cancel timers, and the problems with setInterval.',
   array['timers schedule callbacks on the task queue', 'the delay is a minimum, not a guarantee', 'clearTimeout and clearInterval cancel them', 'setInterval can pile up callbacks if work is slow', 'a recursive setTimeout gives more control', 'requestAnimationFrame syncs with screen refresh for animations', 'inactive tabs throttle timers'],
   'Should explain that delays are minimums and describe setInterval pitfalls.'),

  (2, 'Forms and Validation', 'medium',
   'How do you handle forms in JavaScript? Explain the submit event, preventDefault, FormData, HTML constraint validation, and why server-side validation is still needed.',
   array['listen for the submit event', 'preventDefault stops the default page reload', 'FormData reads the form values', 'required, pattern and type attributes with the constraint validation API', 'show clear error messages and accessible hints', 'client validation is for user experience only', 'always validate and sanitize on the server'],
   'Must explain that client-side validation cannot replace server-side validation.'),

  (2, 'Module Pattern and IIFE', 'medium',
   'What is an immediately invoked function expression (IIFE) and the module pattern? How did developers create private state before ES modules and classes with private fields?',
   array['an IIFE runs immediately and creates a private scope', 'variables inside are not leaked to the global scope', 'the module pattern returns an object exposing only public methods', 'private state is kept in a closure', 'ES modules and private class fields replace most uses today', 'helped avoid global name collisions'],
   'Should explain the IIFE and how closures create privacy.'),

  (2, 'Promisifying and Async Iteration', 'hard',
   'How would you convert a callback-based function into one that returns a Promise? Explain the Node error-first callback convention and how for await...of helps with streams of async values.',
   array['wrap the call in new Promise and call resolve or reject in the callback', 'error-first callback convention: callback(err, result)', 'util.promisify in Node.js', 'avoid the explicit construction anti-pattern when a promise already exists', 'for await...of consumes async iterables', 'handle errors with try and catch', 'cleanup on early exit'],
   'Should show the promise wrapping pattern and the error-first convention.'),

  (2, 'Sorting with Comparators', 'medium',
   'How do you sort arrays of objects or strings in JavaScript? Explain the comparator function, localeCompare for text, sorting by several fields, and that Array.prototype.sort is stable in modern engines.',
   array['the comparator returns negative, zero or positive', 'a - b sorts numbers ascending', 'localeCompare sorts text correctly for different languages', 'chain comparisons for multiple fields with ||', 'sort mutates the array, toSorted returns a copy', 'sort is stable in modern engines', 'copy with a spread before sorting if you must not mutate'],
   'Should show a numeric and a multi-field sort and mention mutation.'),

  (2, 'Regular Expressions', 'medium',
   'How do regular expressions work in JavaScript? Explain literals, flags such as g and i, test, match and matchAll, capture groups, and the risk of catastrophic backtracking.',
   array['regex literals like /abc/g', 'flags: g, i, m and u', 'test returns a boolean', 'match and matchAll return matches', 'capture groups and named groups', 'replace with a callback or group references', 'backtracking can cause very slow patterns on crafted input', 'regexes are poor at parsing nested structures'],
   'Should explain common methods and groups and mention backtracking risks.'),

  (2, 'Intl and Localization', 'medium',
   'How do you format numbers, currencies and dates for different locales in JavaScript? Explain Intl.NumberFormat and Intl.DateTimeFormat, and why you should not build date or currency strings by hand.',
   array['Intl.NumberFormat formats numbers and currencies by locale', 'Intl.DateTimeFormat formats dates and supports time zones', 'toLocaleString is a shortcut', 'locale and options arguments', 'different locales use different separators and orders', 'store UTC and keep money as integers of the smallest unit', 'Intl.PluralRules and RelativeTimeFormat'],
   'Should explain the Intl formatters and why manual formatting is fragile.'),

  (2, 'Observers', 'hard',
   'What are IntersectionObserver and MutationObserver? Give practical uses such as lazy loading images and infinite scroll, and explain why they are better than scroll event handlers.',
   array['IntersectionObserver reports when an element enters or leaves the viewport', 'lazy loading images and infinite scroll', 'runs off the main scroll handler path and is more efficient', 'MutationObserver watches DOM changes', 'disconnect observers when no longer needed', 'ResizeObserver for size changes'],
   'Should explain at least two observers with realistic uses.'),

  (2, 'Web Workers', 'hard',
   'What is a Web Worker? Explain how it runs code off the main thread, how messages are passed with postMessage, what a worker cannot access, and when you would use one.',
   array['runs JavaScript in a separate thread', 'communicates by postMessage and onmessage', 'data is copied with structured cloning, or transferred', 'no access to the DOM', 'keeps the UI responsive during heavy computation', 'examples: image processing, parsing large files', 'worker startup cost and message overhead'],
   'Should explain message passing and the no-DOM restriction with a realistic use.'),

  (2, 'Tooling: npm, Bundlers and Babel', 'medium',
   'What do npm, package.json and package-lock.json do? Explain semantic versioning, devDependencies versus dependencies, and the roles of a bundler and Babel.',
   array['npm installs and manages packages', 'package.json lists dependencies and scripts', 'the lock file makes installs reproducible', 'semantic versioning: major.minor.patch', 'caret and tilde version ranges', 'devDependencies are for build and test tools', 'bundlers combine and optimize modules', 'Babel transpiles newer syntax for older browsers'],
   'Should explain the files and versioning and the purpose of a bundler.'),

  (2, 'Problem Solving: Flatten an Array', 'medium',
   'How would you flatten a deeply nested array such as [1, [2, [3, [4]]]]? Show a recursive solution and an alternative using built-in methods, and discuss complexity.',
   array['recursion with Array.isArray and concat or spread', 'iterative approach using a stack', 'Array.prototype.flat(Infinity) is built in', 'reduce can build the result', 'O(n) over the total number of elements', 'very deep nesting can exceed the call stack in the recursive version'],
   'Should give a correct recursive solution and mention flat.'),

  (2, 'Problem Solving: Implement Promise.all', 'hard',
   'How would you implement your own version of Promise.all? Describe how results keep their order, how rejection is handled, and how an empty input behaves.',
   array['return a new Promise', 'track the number of resolved promises with a counter', 'store each result at its original index', 'resolve when the counter reaches the length', 'reject immediately on the first rejection', 'wrap non-promise values with Promise.resolve', 'an empty array resolves immediately with an empty array'],
   'Should describe order preservation and first-rejection behavior correctly.'),

  -- ============ ROUND 3: ADVANCED / JOB ============
  (3, 'Proxy and Reflect', 'hard',
   'What are Proxy and Reflect in JavaScript? Explain traps such as get, set and has, give practical uses like validation, logging or reactivity, and mention performance and debugging costs.',
   array['a Proxy wraps an object and intercepts operations', 'traps such as get, set, has, deleteProperty and apply', 'Reflect provides the default behavior for each operation', 'uses: validation, default values, logging and change tracking', 'frameworks use proxies for reactivity', 'proxies are slower and harder to debug', 'proxy invariants and the this value'],
   'Should explain traps and Reflect with a realistic use and a trade-off.'),

  (3, 'WeakMap, WeakSet and WeakRef', 'hard',
   'What are WeakMap, WeakSet and WeakRef? Explain how they relate to garbage collection, and give examples where they prevent memory leaks.',
   array['keys of a WeakMap are held weakly', 'entries can be collected when the key is no longer referenced elsewhere', 'WeakMap keys must be objects', 'no size and no iteration', 'use case: private data or caches keyed by DOM nodes', 'WeakRef and FinalizationRegistry give weak references with unpredictable timing', 'do not rely on garbage collection timing'],
   'Should explain weak holding and a leak-prevention use case.'),

  (3, 'Virtual DOM and Rendering Updates', 'hard',
   'How do UI frameworks decide what to update in the DOM? Explain direct DOM manipulation, the virtual DOM and reconciliation, why keys matter in lists, and what makes a re-render expensive.',
   array['DOM updates are costly when done carelessly', 'the virtual DOM is an in-memory description of the UI', 'diffing finds what changed and applies minimal DOM updates', 'keys let the framework match list items between renders', 'avoid creating new objects and functions that trigger needless updates', 'batching updates', 'other approaches: fine-grained reactivity'],
   'Should explain diffing and keys and what causes unnecessary renders.'),

  (3, 'Bundlers, Tree Shaking and Code Splitting', 'hard',
   'How do bundlers such as Vite or webpack make a site faster? Explain tree shaking, code splitting, dynamic import, caching with hashed filenames, and what can prevent tree shaking.',
   array['bundlers combine modules and optimize output', 'tree shaking removes unused exports from ES modules', 'side effects and CommonJS can prevent tree shaking', 'code splitting loads code on demand with dynamic import()', 'hashed filenames allow long-term caching', 'minification and compression', 'analyze bundle size with a visualizer'],
   'Should explain tree shaking and code splitting with their limits.'),

  (3, 'Service Workers and Caching', 'hard',
   'What is a service worker? Explain its lifecycle, caching strategies such as cache first and network first, offline support, and the risks of serving stale content.',
   array['a script that runs in the background and intercepts network requests', 'lifecycle: register, install, activate', 'Cache API stores responses', 'strategies: cache first, network first, stale while revalidate', 'enables offline use and push notifications', 'updating a service worker and old cached files', 'requires HTTPS'],
   'Should explain the lifecycle, a caching strategy and the stale content risk.'),

  (3, 'Authentication Flows', 'hard',
   'How does authentication typically work in a web app? Compare session cookies with JWTs, explain access and refresh tokens, where to store them, and the basic idea of OAuth login.',
   array['session cookie: the server stores session data and the browser sends the cookie', 'JWT: a signed token the client sends with requests', 'httpOnly, Secure and SameSite cookie flags', 'storing tokens in localStorage exposes them to XSS', 'short-lived access tokens with refresh tokens', 'OAuth lets users sign in with a provider without sharing a password', 'logout and token revocation'],
   'Should compare cookies and JWTs with a security-aware view of storage.'),

  (3, 'Real-time Communication', 'hard',
   'Compare polling, long polling, Server-Sent Events and WebSockets for real-time updates. When would you choose each, and what problems appear when scaling?',
   array['polling repeats requests and wastes bandwidth', 'long polling holds the request open', 'SSE is one-way from server to client over HTTP', 'WebSockets provide two-way communication', 'reconnection and heartbeats', 'scaling needs sticky sessions or a message broker', 'choose the simplest tool that meets the need'],
   'Should compare the four options and give a reasoned choice for a scenario.'),

  (3, 'Node.js Streams and Middleware', 'hard',
   'What are streams in Node.js, and why do they matter? Explain backpressure, piping, and how Express middleware functions form a request pipeline.',
   array['streams process data in chunks instead of loading everything into memory', 'readable, writable and transform streams', 'pipe connects streams and handles backpressure', 'backpressure slows the producer when the consumer is slow', 'Express middleware has req, res and next', 'order of middleware matters', 'error-handling middleware has four arguments'],
   'Should explain streams and backpressure and the middleware pipeline.'),

  (3, 'Prototype Pollution and Dependency Risks', 'hard',
   'What is prototype pollution in JavaScript, and how can it be exploited? Also discuss risks from npm dependencies and how you reduce them.',
   array['attacker-controlled keys such as __proto__ modify Object.prototype', 'unsafe recursive merge or clone functions are common causes', 'can change application behavior everywhere', 'defenses: validate keys, use Object.create(null) or Map, freeze prototypes', 'npm audit and dependency updates', 'lock files and pinned versions', 'malicious or abandoned packages, so review what you install'],
   'Must explain prototype pollution with a cause and give defenses, plus dependency hygiene.'),

  (3, 'Accessibility', 'hard',
   'How do you make a web interface accessible? Discuss semantic HTML, keyboard navigation, focus management, ARIA, color contrast and testing with screen readers.',
   array['use semantic elements such as button, nav and label', 'everything must work with a keyboard', 'visible focus and logical focus order', 'ARIA only when native elements are not enough', 'alt text for images', 'color contrast and not relying on color alone', 'test with automated tools and manually with a screen reader'],
   'Should cover several practical areas, with semantic HTML as the foundation.'),

  (3, 'Race Conditions in Async UI Code', 'hard',
   'A search box sends a request on every keystroke, and sometimes old results replace newer ones. Why does this happen and how do you fix it?',
   array['responses can arrive out of order', 'an older slower request can overwrite a newer result', 'fix by cancelling the previous request with AbortController', 'or ignore stale responses using a request id', 'debounce the input', 'handle abort errors quietly', 'the same issue appears in effects and navigation'],
   'Should explain the out-of-order cause and give at least two fixes.'),

  (3, 'Long Tasks and Main Thread Blocking', 'hard',
   'A page freezes while processing a large list. Explain the main thread, long tasks, and techniques such as chunking work, requestIdleCallback, Web Workers and virtualization to keep the UI responsive.',
   array['JavaScript and rendering share the main thread', 'tasks longer than about 50 ms cause jank', 'split work into chunks with setTimeout or scheduler APIs', 'requestIdleCallback for low-priority work', 'move heavy computation to a Web Worker', 'virtualize long lists so only visible rows render', 'measure with the performance panel'],
   'Should explain the cause and give several practical techniques.'),

  (3, 'Debugging: map and parseInt', 'hard',
   'What does ["1", "2", "3"].map(parseInt) return, and why? How would you fix it?',
   array['returns [1, NaN, NaN]', 'map passes the value, the index and the array to the callback', 'parseInt uses the second argument as the radix', 'parseInt("2", 1) is NaN because radix 1 is invalid', 'parseInt("3", 2) is NaN because 3 is not a binary digit', 'fix with map(Number) or map(s => parseInt(s, 10))', 'be careful passing functions directly as callbacks'],
   'Must give the correct result and explain the radix argument.'),

  (3, 'Error Monitoring in Production', 'hard',
   'How would you find and fix errors that only happen for real users in production? Discuss global error handlers, source maps, error tracking tools, structured logging and releasing safely.',
   array['window.onerror and the unhandledrejection event', 'error boundaries in frameworks', 'source maps turn minified stack traces back into readable ones', 'error tracking tools collect context such as browser and user actions', 'log with enough context but without personal data', 'feature flags and gradual rollouts', 'reproduce, fix, add a test and monitor the result'],
   'Should describe how errors are captured with useful context and how releases are made safer.'),

  (3, 'Behavioural: A Hard Production Bug', 'hard',
   'Tell me about the hardest bug you have fixed in a JavaScript application. How did you find the cause, what was the fix, and what did you change to prevent it from coming back?',
   array['a specific, honest example', 'how the bug was reproduced and isolated', 'tools used such as DevTools, logs and breakpoints', 'the root cause, not only the symptom', 'the fix and a regression test', 'what was learned or improved afterwards', 'clear communication of the impact'],
   'This is a behavioural and technical question. Reward specific, honest detail. A vague answer without a concrete bug should score low.')
) as v(round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'javascript';