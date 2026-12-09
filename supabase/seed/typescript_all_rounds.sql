-- 1) Add the language (does nothing if it already exists)
insert into public.languages (name, slug, description, sort_order, is_active)
values ('TypeScript', 'typescript', 'Types, generics, utility types, real-world typing', 7, true)
on conflict (slug) do nothing;

-- 2) Add the 45 questions
insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, v.round, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  -- ============ ROUND 1: FUNDAMENTALS ============
  (1, 'What TypeScript Is', 'easy',
   'What is TypeScript and how does it relate to JavaScript? What problems does it solve, and does it change how code runs?',
   array['TypeScript is a typed superset of JavaScript', 'compiles to plain JavaScript', 'type checking happens at compile time', 'types are erased and do not exist at runtime', 'catches errors early and improves editor support', 'all valid JavaScript is valid TypeScript'],
   'Must explain that types are checked at compile time and erased afterwards. Bonus for mentioning tooling benefits.'),

  (1, 'Basic Types', 'easy',
   'What are the basic types in TypeScript? Explain arrays, tuples, enums, void, null and undefined, and how type annotations are written.',
   array['string, number, boolean', 'arrays written as number[] or Array<number>', 'tuples have a fixed length and ordered types', 'enums give names to constants', 'void for functions that return nothing', 'annotation syntax: name: type', 'null and undefined are separate types'],
   'Should name the main types and show how annotations look. Bonus for tuples and enums.'),

  (1, 'Type Inference', 'easy',
   'What is type inference? When should you write type annotations yourself, and when is it better to let TypeScript infer?',
   array['the compiler works out types from values and usage', 'const x = 5 infers a literal or number type', 'function parameters usually need annotations', 'annotate function boundaries and public APIs', 'inferred return types are fine for small local functions', 'avoid redundant annotations on obvious values'],
   'Should explain inference and give a sensible rule for where annotations help.'),

  (1, 'any, unknown and never', 'medium',
   'Explain the difference between any, unknown and never. When would you use each?',
   array['any turns off type checking for a value', 'unknown accepts anything but must be narrowed before use', 'never is the type of values that cannot occur', 'never appears in functions that always throw and in exhaustive checks', 'prefer unknown over any for untrusted data', 'any spreads and hides bugs'],
   'Must distinguish any from unknown and give a real use for never.'),

  (1, 'Interfaces and Type Aliases', 'medium',
   'What is the difference between interface and type? When would you choose one over the other?',
   array['both describe object shapes', 'interfaces can be extended and merged through declaration merging', 'type aliases can name unions, intersections, tuples and primitives', 'classes can implement interfaces', 'interfaces often give clearer error messages for object shapes', 'pick one convention and stay consistent'],
   'Should compare the two honestly, including declaration merging and unions.'),

  (1, 'Union and Intersection Types', 'medium',
   'Explain union types (A | B) and intersection types (A & B) with examples. How do you work with a value of a union type?',
   array['union means one of several types', 'intersection combines types into one that has all members', 'only shared members are accessible on a union without narrowing', 'narrow with typeof, in or instanceof', 'example: string | number', 'intersections are often used to combine object types'],
   'Should explain both with examples and mention narrowing.'),

  (1, 'Literal Types and Enums', 'medium',
   'What are literal types? Compare a union of string literals with an enum, and say which you prefer and why.',
   array['a literal type is one exact value such as the text success', 'union of literals is a lightweight, erasable alternative', 'enums generate runtime code', 'numeric enums allow reverse mapping', 'literal unions work well with narrowing and autocomplete', 'as const objects are another option'],
   'Should compare both approaches and give a reasoned preference.'),

  (1, 'Optional and Readonly', 'easy',
   'How do optional properties, optional parameters, default parameters and the readonly modifier work?',
   array['property? marks a property as optional, type includes undefined', 'optional parameters must come after required ones', 'default parameter values make a parameter optional', 'readonly prevents reassignment of a property', 'readonly is a compile-time check only', 'Readonly<T> makes all properties readonly'],
   'Should explain all four features and that readonly is compile-time only.'),

  (1, 'Function Types', 'easy',
   'How do you type functions in TypeScript? Cover parameter and return types, optional and rest parameters, and function type expressions.',
   array['parameter types and return type annotations', 'void return type', 'optional and default parameters', 'rest parameters typed as arrays', 'function type expression such as (a: number) => string', 'callback parameter typing'],
   'Should show typed parameters and returns and a function type for callbacks.'),

  (1, 'Arrays and Tuples', 'easy',
   'What is the difference between an array and a tuple in TypeScript? How do readonly arrays and destructuring fit in?',
   array['arrays hold any number of items of one type', 'tuples have fixed length and a type for each position', 'readonly arrays disallow mutation methods', 'destructuring works with both', 'optional and rest elements in tuples', 'tuples are useful for return values such as a state and setter pair'],
   'Should distinguish arrays from tuples and give a use case for tuples.'),

  (1, 'Type Assertions', 'medium',
   'What is a type assertion? How does it differ from a type cast in other languages, and what are the risks of the as keyword and the non-null assertion operator (!)?',
   array['assertion tells the compiler to treat a value as a type', 'no runtime conversion or check happens', 'as can hide real type errors', 'non-null assertion removes null and undefined from the type without checking', 'prefer type guards and narrowing', 'assertions are sometimes needed for DOM elements or legacy code'],
   'Must state that assertions do not change runtime values and name the risks.'),

  (1, 'Null Safety', 'medium',
   'What does the strictNullChecks option do? Explain optional chaining (?.) and the nullish coalescing operator (??).',
   array['without it null and undefined are assignable to every type', 'with it you must handle them explicitly', 'optional chaining stops and returns undefined if a value is null or undefined', 'nullish coalescing falls back only for null or undefined', 'difference from || which also treats 0 and empty string as falsy', 'part of the strict family of options'],
   'Should explain the option and the difference between ?? and ||.'),

  (1, 'Classes', 'medium',
   'How do classes work in TypeScript? Explain access modifiers, readonly, parameter properties and abstract classes.',
   array['public, private and protected modifiers', 'private is checked at compile time only, while #name is private at runtime', 'parameter properties declare and assign fields in the constructor', 'abstract classes cannot be instantiated', 'implements checks that a class matches an interface', 'extends and super for inheritance'],
   'Should cover modifiers and parameter properties and the compile-time nature of private.'),

  (1, 'Compiling and tsconfig', 'easy',
   'How does TypeScript code get compiled? What is tsconfig.json and which options matter most?',
   array['tsc compiles TypeScript to JavaScript', 'tsconfig.json configures the compiler', 'target and module settings', 'strict enables a group of safety checks', 'outDir, rootDir and include', 'noEmit when a bundler produces the output', 'source maps help debugging'],
   'Should explain the compile step and name key tsconfig options, especially strict.'),

  (1, 'Type Narrowing', 'medium',
   'What is type narrowing? Describe the ways TypeScript narrows types: typeof, instanceof, truthiness, equality and the in operator.',
   array['the compiler refines a type inside a branch based on checks', 'typeof for primitives', 'instanceof for classes', 'truthiness narrows away null and undefined', 'equality checks narrow to literal types', 'in operator checks for a property', 'control flow analysis'],
   'Should explain narrowing with at least three techniques and examples.'),

  -- ============ ROUND 2: INTERMEDIATE ============
  (2, 'Generics', 'medium',
   'What are generics and why are they useful? Write or describe a generic function, a generic interface and a generic constraint.',
   array['type parameters make code reusable while staying type-safe', 'example: function identity<T>(value: T): T', 'generic interfaces and classes such as Box<T>', 'constraints with extends', 'default type parameters', 'inference of type arguments from usage'],
   'Should explain the purpose and show at least a generic function and a constraint.'),

  (2, 'keyof and Indexed Access', 'hard',
   'Explain keyof, typeof in a type position and indexed access types. How would you write a type-safe getProperty function?',
   array['keyof T gives a union of the property names', 'T[K] looks up the type of a property', 'K extends keyof T constrains the key', 'return type is T[K]', 'typeof value gets the type of a variable', 'prevents passing keys that do not exist'],
   'Must show the generic getProperty signature with K extends keyof T.'),

  (2, 'Utility Types', 'medium',
   'Describe the common built-in utility types: Partial, Required, Readonly, Pick, Omit, Record, Exclude and ReturnType. Give a practical use for several.',
   array['Partial makes all properties optional, for update objects', 'Required makes all properties required', 'Readonly makes properties readonly', 'Pick selects some properties and Omit removes some', 'Record<K, V> builds an object type from keys and values', 'Exclude and Extract filter union members', 'ReturnType and Parameters read function types'],
   'Should explain at least five utility types with sensible examples.'),

  (2, 'Discriminated Unions', 'hard',
   'What is a discriminated union? Show how you would model loading, success and error states, and how you check that a switch handles every case.',
   array['union of object types sharing a literal tag property', 'switching on the tag narrows the type', 'each variant carries only its own data', 'exhaustiveness check by assigning the leftover value to never', 'avoids impossible states such as data present while loading', 'common in reducers and API state'],
   'Should model the three states and show exhaustiveness checking with never.'),

  (2, 'Type Guards', 'medium',
   'What are user-defined type guards? Show how to write a function with a type predicate, and compare it with typeof and instanceof checks.',
   array['function returning value is Type', 'the compiler narrows in the true branch', 'useful for checking unknown data or interfaces', 'typeof and instanceof cannot test interfaces', 'assertion functions throw instead of returning a boolean', 'the guard body must really verify the type'],
   'Should show a type predicate and explain why guards are needed for interfaces.'),

  (2, 'Mapped and Conditional Types', 'hard',
   'Explain mapped types and conditional types. Describe how Partial could be written with a mapped type and what infer does in a conditional type.',
   array['mapped type iterates over keys: [K in keyof T]', 'Partial<T> is { [K in keyof T]?: T[K] }', 'modifiers can be added or removed with + and -', 'conditional type: T extends U ? X : Y', 'infer captures a type inside the condition', 'example: extracting the element type of an array or a promise result'],
   'Should show the mapped type form and a conditional type with infer.'),

  (2, 'Function Overloads', 'medium',
   'What are function overloads in TypeScript? How are they written, and when would a union type or a generic be a better choice?',
   array['several overload signatures followed by one implementation', 'the implementation signature is not visible to callers', 'describes different input and output combinations', 'unions are simpler when the return type does not depend on the input', 'generics for relationships between input and output', 'overload order matters'],
   'Should explain the syntax and give a sensible alternative.'),

  (2, 'Declaration Merging', 'hard',
   'What is declaration merging? How would you extend a third-party type, such as adding a property to the Express Request object?',
   array['interfaces with the same name in the same scope are merged', 'module augmentation with declare module', 'global augmentation with declare global', 'put the declaration in a .d.ts or a file included by tsconfig', 'safer than casting every time', 'be careful to keep types accurate at runtime'],
   'Should explain merging and show module augmentation for a library type.'),

  (2, 'Declaration Files', 'medium',
   'What are .d.ts declaration files and DefinitelyTyped? How do you get types for a JavaScript library that has none?',
   array['.d.ts files describe types without implementation', 'many libraries ship their own types', '@types packages come from DefinitelyTyped', 'declare module as a quick shim', 'write a minimal declaration for untyped code', 'skipLibCheck skips checking declaration files'],
   'Should explain declaration files and the options for untyped libraries.'),

  (2, 'Modules', 'medium',
   'How do modules work in TypeScript? Explain import and export, import type, module resolution, and whether namespaces are still needed.',
   array['ES module syntax with import and export', 'import type is erased at compile time', 'default and named exports', 'moduleResolution decides how paths are found', 'namespaces are mostly legacy', 'isolatedModules and bundler compatibility'],
   'Should explain ES modules and import type, and that namespaces are rarely needed now.'),

  (2, 'Typing Async Code', 'medium',
   'How do you type asynchronous code? Cover Promise<T>, async function return types, error handling and the Awaited utility type.',
   array['async functions return Promise<T>', 'await unwraps the promise', 'annotate with Promise<User> rather than User', 'errors in catch are unknown', 'Promise.all keeps tuple types', 'Awaited<T> unwraps nested promises'],
   'Should show correct Promise typing and mention error handling.'),

  (2, 'Runtime Validation', 'hard',
   'Types are erased at runtime. How do you safely handle data from an API or JSON.parse, and why is a type assertion on the response not enough?',
   array['JSON.parse and fetch return any or unknown', 'an assertion does not check the data', 'validate at the boundary', 'write type guards or use a schema library such as Zod', 'infer the TypeScript type from the schema', 'treat external data as unknown until validated'],
   'Must explain that TypeScript cannot validate runtime data and describe a validation approach.'),

  (2, 'as const and Union Alternatives', 'medium',
   'What does as const do? Show how an as const object can replace an enum and how you derive a union type from it.',
   array['as const makes literals narrow and properties readonly', 'object with as const keeps exact values', 'typeof obj[keyof typeof obj] builds a union of the values', 'no runtime enum code needed', 'array with as const gives a readonly tuple', 'useful for configuration and option lists'],
   'Should show the as const pattern and the derived union type.'),

  (2, 'Structural Typing', 'hard',
   'What is structural typing? Explain excess property checks and how you can still create nominal-like types such as UserId versus OrderId.',
   array['compatibility depends on shape, not on declared names', 'an object with extra properties is assignable if assigned from a variable', 'excess property checks apply to fresh object literals', 'two different aliases of string are interchangeable', 'branded types add a fake tag with an intersection', 'brand the type and create it through a validating function'],
   'Should explain shape-based compatibility and give the branding technique.'),

  (2, 'Problem Solving: groupBy', 'hard',
   'Write or describe a type-safe groupBy function that groups an array of objects by one of their properties. What generics and constraints do you need?',
   array['generic type T for the items and K extends keyof T for the key', 'return type like Record<string, T[]> or a Map', 'loop with reduce and create the array when missing', 'key value must be usable as an object key', 'callback version groupBy(items, item => item.category)', 'keep the function pure and typed'],
   'Should give a correct generic signature and sensible implementation.'),

  -- ============ ROUND 3: ADVANCED / JOB ============
  (3, 'Migrating from JavaScript', 'hard',
   'You must migrate a large JavaScript codebase to TypeScript without stopping feature work. How would you plan and carry it out?',
   array['allowJs and checkJs to start type checking gradually', 'convert files incrementally starting with leaf modules', 'enable strict flags step by step', 'add types for third-party libraries', 'track and reduce uses of any', 'run type checking in CI', 'agree on conventions and train the team'],
   'Should describe an incremental, low-risk plan with tooling and team practices.'),

  (3, 'Variance', 'hard',
   'Explain covariance and contravariance in TypeScript. What does strictFunctionTypes change, and why is array assignment considered unsound?',
   array['covariant: a subtype can be used where a supertype is expected', 'function parameters should be contravariant', 'strictFunctionTypes checks parameters contravariantly for function types', 'method parameters stay bivariant for compatibility', 'arrays are treated covariantly, so unsafe writes are possible', 'in and out variance annotations on type parameters'],
   'Should explain both directions with a function example and mention the array unsoundness.'),

  (3, 'Advanced Conditional Types', 'hard',
   'How do distributive conditional types behave? Write or describe a type that unwraps a Promise, and explain how never behaves in conditional types.',
   array['a conditional type over a naked type parameter distributes over unions', 'wrap in a tuple to prevent distribution', 'type Unwrap<T> = T extends Promise<infer U> ? U : T', 'never distributes to never when it is the checked type', 'infer extracts types from structures', 'recursive conditional types for deep unwrapping'],
   'Should explain distribution and give a correct infer example.'),

  (3, 'Template Literal Types', 'hard',
   'What are template literal types? Show a practical use such as typed event names or API route keys, and mention built-in string manipulation types.',
   array['string types built from other string types', 'example: on${Capitalize<Event>}', 'combines with unions to generate all combinations', 'Uppercase, Lowercase, Capitalize and Uncapitalize', 'mapped types with key remapping using as', 'gives autocomplete for string-based APIs'],
   'Should explain the idea with a realistic example.'),

  (3, 'Branded Types', 'hard',
   'Why would you use branded or opaque types, and how do you implement one safely? Give an example where it prevents a real bug.',
   array['prevents mixing values with the same underlying type such as UserId and OrderId', 'implemented by intersecting with a tag type', 'unique symbol or a literal brand property', 'create values only through a function that validates', 'no runtime cost because the brand is only in types', 'trade-off: some friction when constructing values'],
   'Should explain the bug it prevents and show the intersection technique.'),

  (3, 'Reading Complex Type Errors', 'hard',
   'You get a long, confusing error such as a type is not assignable to another with nested generics. How do you debug it?',
   array['read the error from the bottom, where the actual mismatch is', 'hover to see inferred types', 'reduce to a minimal reproduction', 'break the type into named parts', 'check inference and add explicit type arguments', 'narrow or fix the source rather than adding as any', 'check library versions and strictness settings'],
   'Should show a systematic approach and avoid the shortcut of casting everything.'),

  (3, 'satisfies and Configuration Objects', 'hard',
   'What does the satisfies operator do? Compare it with a type annotation and a type assertion using a configuration object as an example.',
   array['satisfies checks that a value matches a type without widening it', 'annotation widens the value to the declared type', 'assertion skips the check', 'keeps literal types and specific keys for autocomplete', 'catches typos in keys', 'works well together with as const'],
   'Must contrast the three and show why satisfies keeps precise types.'),

  (3, 'Type Checking Performance', 'hard',
   'The TypeScript compiler has become slow on a large project. How would you find the cause and speed it up?',
   array['measure with --extendedDiagnostics and --generateTrace', 'overly complex conditional types, huge unions and deep recursion', 'incremental builds and project references', 'skipLibCheck', 'separate type checking from bundling with esbuild or swc', 'simplify types and add explicit annotations on exported functions', 'split large projects'],
   'Should start with measurement and give several concrete fixes.'),

  (3, 'React with TypeScript', 'hard',
   'How do you type React components? Cover props and children, event handlers, useState, useReducer with a discriminated union, and a generic component.',
   array['props interface or type', 'children typed as ReactNode', 'event types such as ChangeEvent<HTMLInputElement>', 'useState<User | null>(null)', 'reducer actions as a discriminated union', 'generic components such as List<T>', 'avoid React.FC unless there is a reason'],
   'Should show typed props, events and state, and a discriminated union for the reducer.'),

  (3, 'Typing a Node and Express API', 'hard',
   'How do you add types to a Node and Express API? Cover request and response types, typed environment variables, extending the Request object and validating input.',
   array['generics on Request for params, body and query', 'validate input with a schema library instead of trusting types', 'declaration merging to add user to Request', 'parse and validate process.env once at startup', 'typed error handling middleware', 'shared types between client and server'],
   'Should combine static typing with runtime validation and mention declaration merging.'),

  (3, 'Error Handling Patterns', 'hard',
   'How do you handle errors in typed code? Discuss unknown in catch clauses, custom error classes, narrowing errors and a Result type as an alternative to throwing.',
   array['catch variables are unknown with strict settings', 'narrow with instanceof before using the error', 'custom error classes with extra fields', 'Result type as a union of ok and error', 'throwing is invisible in function signatures', 'choose a consistent strategy for the codebase'],
   'Should explain narrowing unknown errors and compare throwing with a Result type.'),

  (3, 'Where Type Safety Ends', 'hard',
   'Name situations where TypeScript gives a false sense of safety and how you reduce those risks.',
   array['any leaks from untyped libraries and JSON', 'type assertions bypass checks', 'indexed access can return undefined, use noUncheckedIndexedAccess', 'external data is unvalidated at runtime', 'array covariance and method bivariance', 'mitigate with strict mode, unknown, validation and lint rules against any'],
   'Should list realistic holes and concrete mitigations.'),

  (3, 'Build Pipelines and Libraries', 'hard',
   'How do compilation and type checking fit into a real build? Explain tsc versus bundlers, project references in a monorepo, and what you need to publish a library with types.',
   array['tsc can type check and emit, bundlers often only strip types', 'run tsc --noEmit as a separate check', 'project references and incremental builds for monorepos', 'generate .d.ts files with declaration: true', 'package.json types and exports fields', 'test the published types from a consumer project'],
   'Should separate type checking from bundling and describe how libraries ship types.'),

  (3, 'Designing a Type-Safe API Client', 'hard',
   'How would you design a type-safe client for a REST API so that calling an endpoint gives the right request and response types?',
   array['map route names to request and response types in one interface', 'generic function request<K extends keyof Routes>(route: K, ...)', 'generate types from an OpenAPI schema', 'validate responses at runtime', 'typed error responses', 'single source of truth shared with the server', 'avoid manual duplicate types'],
   'Should propose a generic design tied to one source of truth and mention runtime validation.'),

  (3, 'Project Discussion', 'hard',
   'Tell me about a TypeScript project you built or migrated. What was the hardest typing problem, how did you solve it, and what would you improve?',
   array['clear description of the project and your role', 'a specific typing or architecture challenge', 'reasoning behind the solution', 'tooling and strictness choices', 'result or outcome', 'honest reflection and lessons learned'],
   'This is a behavioural and technical question. Reward specific, honest detail. A vague answer without a concrete problem should score low.')
) as v(round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'typescript';