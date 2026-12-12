insert into public.questions
  (language_id, round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
select l.id, v.round, v.topic, v.difficulty, v.question_text, v.expected_concepts, v.evaluation_criteria
from public.languages l,
(values
  -- ============ ROUND 1: FUNDAMENTALS ============
  (1, 'Project Setup and Running Code', 'easy',
   'How do you set up and run a TypeScript project? Explain installing TypeScript, creating a tsconfig.json, compiling with tsc, running directly with a tool such as tsx or ts-node, and useful npm scripts.',
   array['npm install typescript as a dev dependency', 'npx tsc --init creates tsconfig.json', 'tsc compiles to JavaScript and tsc --watch rebuilds on change', 'tsx or ts-node run TypeScript directly during development', 'npm scripts for build, dev and type checking', 'type packages from @types'],
   'Should describe a working setup and distinguish compiling from running directly.'),

  (1, 'Strict Compiler Options', 'medium',
   'What do the strict compiler options do? Explain noImplicitAny, strictNullChecks and noUncheckedIndexedAccess, and why you would enable strict mode in a new project.',
   array['strict turns on a group of safety checks', 'noImplicitAny forbids untyped values silently becoming any', 'strictNullChecks makes null and undefined explicit', 'noUncheckedIndexedAccess adds undefined to indexed reads', 'catches more bugs at compile time', 'adopt gradually in an existing project'],
   'Should explain at least three options and why strict mode is the right default.'),

  (1, 'Index Signatures and Record', 'medium',
   'What is an index signature? Compare it with Record<string, T> and a Map, and explain the risk when reading a key that does not exist.',
   array['an index signature allows any number of keys of one type', 'Record<K, V> builds an object type from keys and values', 'reading a missing key gives undefined at runtime but is typed as the value type', 'noUncheckedIndexedAccess makes this safer', 'Map suits dynamic keys and frequent changes', 'use a union of literal keys when the set is fixed'],
   'Should compare the options and explain the missing key risk.'),

  (1, 'Nested Object Types', 'easy',
   'How do you type nested objects and arrays of objects? Explain optional nested properties, excess property checks for object literals, and when to extract a named interface.',
   array['inline nested object types', 'named interfaces for reuse and readability', 'optional properties with optional chaining', 'excess property checks apply to fresh object literals', 'arrays typed as Item[]', 'avoid deeply nested inline types'],
   'Should type nested data correctly and explain when to extract an interface.'),

  (1, 'void, undefined and never', 'medium',
   'What is the difference between void, undefined and never as function return types? Give an example for each.',
   array['void means the return value is not meant to be used', 'a callback typed to return void may still return a value', 'undefined is an actual value', 'never is for functions that throw or never finish', 'never also appears in exhaustive checks', 'void versus undefined matters in generics'],
   'Should distinguish the three with correct examples.'),

  (1, 'Rest, Spread and Defaults', 'easy',
   'How do you type rest parameters, spread arguments and default parameter values? What type does a default value give a parameter?',
   array['rest parameters are typed as arrays such as ...nums: number[]', 'tuple types can type rest parameters precisely', 'spreading arrays and objects keeps their types', 'a default value infers the parameter type and makes it optional', 'destructured parameters can be typed', 'optional versus default parameters'],
   'Should show typed rest and default parameters and explain inference from defaults.'),

  (1, 'Interface Extension', 'easy',
   'How do interfaces extend other interfaces? Explain extends with several interfaces, implements in classes, and what happens when members conflict.',
   array['interface B extends A adds to A', 'an interface can extend several interfaces', 'a class implements an interface and must provide every member', 'conflicting property types cause an error', 'intersection types are an alternative', 'implements only checks, it does not copy code'],
   'Should explain extends and implements and the conflict case.'),

  (1, 'Abstract Classes vs Interfaces', 'medium',
   'Compare abstract classes and interfaces in TypeScript. What exists at runtime for each, and when would you choose one?',
   array['interfaces are erased at compile time', 'abstract classes exist at runtime and can hold implementation and state', 'abstract classes cannot be instantiated', 'a class can implement many interfaces but extend only one class', 'interfaces for contracts, abstract classes for shared behavior', 'instanceof works with classes, not interfaces'],
   'Should compare runtime presence and give a rule for choosing.'),

  (1, 'Getters, Setters and Static Members', 'medium',
   'How do getters, setters, static properties and static methods work in TypeScript classes? When would you use each?',
   array['get and set accessors can validate or compute values', 'a getter without a setter is read-only', 'static members belong to the class, not instances', 'accessed through the class name', 'useful for utilities, factories and counters', 'avoid shared mutable static state'],
   'Should explain accessors and static members with realistic uses.'),

  (1, 'Readonly and Immutability', 'medium',
   'How do readonly properties, readonly arrays and Readonly<T> help you write immutable code? What are their limits?',
   array['readonly prevents assignment at compile time', 'readonly string[] removes mutating methods such as push', 'Readonly<T> is shallow', 'nested objects can still be changed', 'no runtime enforcement without Object.freeze', 'create updated copies with spread'],
   'Should explain the benefit and the shallow, compile-time-only limits.'),

  (1, 'Typing Array Methods', 'medium',
   'How does TypeScript infer types for map, filter and reduce? Show how a type predicate lets filter narrow the element type, for example to remove null values.',
   array['map infers the result type from the callback', 'filter keeps the same element type unless a type predicate is used', 'a guard such as (x): x is string narrows the result', 'reduce needs a correctly typed initial value', 'generic argument on reduce when needed', 'newer versions can infer some predicates automatically'],
   'Should show a type predicate used with filter and a typed reduce.'),

  (1, 'JSON and Imports', 'easy',
   'How do you import JSON files and other modules with types? Explain resolveJsonModule, esModuleInterop and import type.',
   array['resolveJsonModule allows importing JSON with an inferred type', 'esModuleInterop smooths default imports from CommonJS modules', 'import type is erased at compile time', 'type-only exports and imports', 'module settings must match the runtime or bundler'],
   'Should explain the three features and when each is needed.'),

  (1, 'Errors in catch Blocks', 'medium',
   'What type does the error have in a catch clause, and how do you use it safely? Show how to narrow an unknown error and extract a message.',
   array['the catch variable is unknown with strict settings', 'narrow with instanceof Error', 'fall back to String(error) for other thrown values', 'anything can be thrown in JavaScript', 'custom error classes carry extra data', 'avoid typing the error as any'],
   'Should show safe narrowing of an unknown error.'),

  (1, 'JSDoc and Documentation', 'easy',
   'How do you document TypeScript code? Explain TSDoc or JSDoc comments, how editors show them, and tags such as @param, @returns, @deprecated and @example.',
   array['/** */ comments attach to the next declaration', 'editors show them on hover', 'types come from annotations, so do not repeat them in comments', '@deprecated marks APIs that should not be used', '@example shows usage', 'document intent and edge cases, not the obvious', 'TypeDoc can generate documentation'],
   'Should explain doc comments and useful tags and avoid redundant type documentation.'),

  (1, 'Common Beginner Mistakes', 'easy',
   'What are common mistakes beginners make in TypeScript? Discuss overusing any, silencing errors with assertions, forgetting await, and mutating shared objects.',
   array['any removes the safety TypeScript provides', 'assertions can hide real errors', 'an unawaited promise is a silent bug', 'mutating shared objects causes surprises', 'confusing types with runtime values', 'not enabling strict mode', 'fix with narrowing, proper types and lint rules'],
   'Should name several realistic mistakes with the correct habit for each.'),

  -- ============ ROUND 2: INTERMEDIATE ============
  (2, 'Generic Classes and Repositories', 'medium',
   'How would you design a generic repository class such as Repository<T extends { id: number }> with methods to add, find and remove items? Explain the constraint and the type safety benefits.',
   array['a generic class parameter T', 'the constraint T extends { id: number } guarantees an id exists', 'methods typed by T', 'a Map<number, T> for storage', 'find returns T | undefined', 'one implementation reused for many entity types'],
   'Should show a correct generic class with a constraint and typed methods.'),

  (2, 'Labeled and Variadic Tuples', 'hard',
   'What are labeled tuple elements and variadic tuple types? Show how they help type a function such as concat or a wrapper that forwards arguments.',
   array['labeled elements such as [name: string, age: number]', 'optional and rest elements in tuples', 'variadic tuples spread other tuples: [...A, ...B]', 'Parameters<F> returns a tuple of argument types', 'generic rest parameters forward arguments with full types', 'labels improve editor hints'],
   'Should explain labels and variadic tuples with a forwarding example.'),

  (2, 'Function Utility Types', 'medium',
   'Explain Parameters, ReturnType, ConstructorParameters, InstanceType and Awaited. Give a realistic use for each.',
   array['Parameters<typeof fn> is a tuple of argument types', 'ReturnType<typeof fn> is the result type', 'ConstructorParameters and InstanceType work with classes', 'Awaited unwraps promise types', 'Awaited<ReturnType<typeof asyncFn>> gives the resolved value type', 'avoids duplicating types by hand'],
   'Should explain all five and give at least two realistic uses.'),

  (2, 'Mixins and Abstract Constructors', 'hard',
   'What is a mixin in TypeScript? Show the constructor type pattern used to add behavior to classes and mention alternatives.',
   array['a function takes a class and returns a class that extends it', 'type Constructor<T = {}> = new (...args: any[]) => T', 'adds methods or properties to the resulting class', 'several mixins can be applied in sequence', 'composition is often simpler', 'typing limits and complexity'],
   'Should show the constructor type pattern and name a simpler alternative.'),

  (2, 'Decorators', 'hard',
   'What are decorators in TypeScript? Explain class and method decorators, the difference between the older experimental decorators and the standard ones, and where frameworks use them.',
   array['functions that annotate or modify classes and members', 'applied with the @ syntax', 'the experimentalDecorators option enables the legacy version', 'standard decorators arrived with TypeScript 5', 'Angular, NestJS and TypeORM rely on them', 'metadata and dependency injection', 'they add hidden behavior, so use them deliberately'],
   'Should explain the idea, the two flavors and framework uses.'),

  (2, 'Type-safe Event Emitter', 'hard',
   'How would you build a type-safe event emitter where on and emit check the event name and the payload type? Show the generic and keyof approach.',
   array['an interface maps event names to payload types', 'on<K extends keyof Events>(name: K, handler: (payload: Events[K]) => void)', 'emit requires the matching payload', 'a Map from event name to a list of handlers', 'on returns an unsubscribe function', 'removes string typos and wrong payloads at compile time'],
   'Should show generic signatures tied to the event map.'),

  (2, 'Composing Types with Intersections', 'medium',
   'How do intersection types let you compose object types? What happens when two types have conflicting properties, and how does that differ from interface extension?',
   array['A & B has all members of both', 'conflicting primitive property types collapse to never', 'interface extends reports an error for conflicts', 'Omit can remove a property before overriding it', 'useful for combining props or mixing configuration types', 'readability of long intersections'],
   'Should explain composition and the conflict behavior compared with extends.'),

  (2, 'Recursive Types', 'hard',
   'How do you write recursive types, for example a JSON value type or a tree node? Mention recursion limits and when to avoid very deep types.',
   array['type Json = string | number | boolean | null | Json[] | { [key: string]: Json }', 'interfaces and type aliases can reference themselves', 'a TreeNode with children: TreeNode[]', 'DeepPartial uses recursion over properties', 'instantiation depth limits and slow compilation', 'keep recursive types simple'],
   'Should give a correct recursive example and mention limits.'),

  (2, 'Ambient Declarations and Globals', 'hard',
   'What does the declare keyword do? Show how you would add a global variable, a property on window, or a module declaration for an untyped library.',
   array['declare describes something that exists at runtime without emitting code', 'declare global inside a module file', 'interface Window augmentation adds properties', 'declare module "name" types an untyped package', '.d.ts files hold ambient declarations', 'declarations must match reality', 'include the files in tsconfig'],
   'Should explain declare and show at least two patterns.'),

  (2, 'Typing the DOM', 'medium',
   'How do you work with the DOM in TypeScript? Explain HTMLElement and its subtypes, the null returned by querySelector, event types and how to type addEventListener callbacks.',
   array['querySelector returns Element | null', 'the generic form querySelector<HTMLInputElement>', 'check for null before use', 'Event, MouseEvent and KeyboardEvent types', 'event.target is typed loosely and needs narrowing', 'avoid unchecked as casts'],
   'Should handle null and typed events correctly.'),

  (2, 'Typed Fetch Wrapper', 'hard',
   'How would you write a typed wrapper around fetch, such as getJson<T>(url)? Discuss the generic parameter, error handling, and why the generic alone does not make the response safe.',
   array['async function getJson<T>(url: string): Promise<T>', 'check response.ok and throw a useful error', 'response.json() returns any or unknown at runtime', 'the generic is only a promise about the shape', 'validate at runtime with a schema', 'AbortSignal for cancellation and timeouts'],
   'Must explain that the generic does not validate the data and describe validation.'),

  (2, 'Path Aliases and Module Resolution', 'medium',
   'How do path aliases such as @/components work in TypeScript? Explain baseUrl and paths, and what else must be configured for the bundler or runtime.',
   array['tsconfig paths map an alias to folders', 'TypeScript only checks types and does not rewrite imports', 'the bundler or runtime needs the same alias configuration', 'moduleResolution settings affect how imports are found', 'keep configurations in sync', 'relative imports are the alternative'],
   'Should explain that the compiler and the runtime resolver are separate concerns.'),

  (2, 'Problem Solving: Typed debounce', 'hard',
   'Write or describe a type-safe debounce function that keeps the parameter types of the wrapped function. Which generics and utility types do you need?',
   array['a generic T extends (...args: any[]) => void', 'the returned function uses Parameters<T>', 'ReturnType<typeof setTimeout> for the timer handle', 'clearTimeout on each call', 'optionally expose a cancel method', 'preserve this if needed'],
   'Should give a correct generic signature using Parameters and handle the timer type.'),

  (2, 'Problem Solving: DeepPartial', 'hard',
   'How would you write a DeepPartial<T> type that makes all nested properties optional? Handle arrays and functions, and explain limitations.',
   array['a mapped type applied recursively', 'T[P] extends object ? DeepPartial<T[P]> : T[P]', 'handle arrays by mapping the element type', 'do not recurse into functions', 'special cases such as Date, Map and Set', 'readonly modifiers and compile-time cost'],
   'Should show the recursive mapped type and mention arrays and special objects.'),

  (2, 'Problem Solving: A pipe Function', 'hard',
   'How would you type a pipe function that chains functions so that the output of each is the input of the next? Show an overload approach for a fixed number of functions.',
   array['overloads for two, three and four functions', 'generics A, B and C link the types between steps', 'each overload returns a function from A to the final type', 'the implementation signature can be looser', 'runtime implementation uses reduce', 'a variadic tuple version is more advanced'],
   'Should show the overload approach with correct chaining of generics.'),

  -- ============ ROUND 3: ADVANCED / JOB ============
  (3, 'Sharing Types in a Monorepo', 'hard',
   'How do you share types between a front end and a back end in a monorepo? Discuss workspaces, project references, a shared package, build order and avoiding duplicated types.',
   array['npm, pnpm or yarn workspaces', 'a shared package that exports types', 'project references with composite enabled', 'tsc --build builds in dependency order', 'import type keeps runtime code separate', 'generate types from a schema when possible', 'avoid circular dependencies'],
   'Should describe a workable structure and the build order concern.'),

  (3, 'State Machines in the Type System', 'hard',
   'How would you model a state machine such as an order that moves from created to paid to shipped, so that invalid transitions do not compile? Show the idea with discriminated unions and a transition table.',
   array['each state is a type with a status tag', 'transition functions accept one state and return the next', 'a mapping of allowed transitions', 'exhaustive switch with never', 'impossible states cannot be represented', 'external data still needs runtime checks'],
   'Should show typed transitions and explain the remaining need for runtime validation.'),

  (3, 'Limits of Type-Level Programming', 'hard',
   'Type-level programming can become very complex. When is it worth it, when does it harm a team, and how do you keep types maintainable and fast to compile?',
   array['worth it for library APIs and safety-critical code', 'costs: readability, compile time and confusing errors', 'recursion depth limits', 'prefer simple types for application code', 'document and test complex types', 'hide complexity behind a simple public API'],
   'Should give a balanced view with concrete criteria.'),

  (3, 'Typed Routing with Template Literals', 'hard',
   'How could template literal types help build type-safe routes, for example extracting parameter names from the path /users/:id/posts/:postId?',
   array['template literal types can match string patterns', 'infer extracts the parameter names recursively', 'produce an object type such as { id: string; postId: string }', 'a link function requires the right params', 'compile-time errors for missing params', 'complexity limits and the alternative of generated routes'],
   'Should explain the extraction idea and its practical benefit and limits.'),

  (3, 'Schema-first Types', 'hard',
   'What is the schema-first approach, where you define a runtime schema (for example with Zod) and infer the TypeScript type from it? Compare it with hand-written interfaces and with types generated from OpenAPI.',
   array['one source of truth for runtime validation and static types', 'z.infer<typeof schema> derives the type', 'no drift between the validator and the type', 'OpenAPI or GraphQL generation keeps clients in sync with the server', 'trade-offs: bundle size and learning curve', 'transformations and branded types'],
   'Should explain the single source of truth idea and compare it with alternatives.'),

  (3, 'Upgrading TypeScript and Dependencies', 'hard',
   'How do you upgrade TypeScript or a library with breaking type changes in a large codebase? Describe a safe process.',
   array['read the release notes first', 'upgrade on a branch and fix compiler errors', 'rely on CI and tests', 'lock file and pinned versions', 'codemods for repetitive changes', 'temporary ts-expect-error with a tracked follow-up', 'upgrade linting tools together'],
   'Should describe an incremental, reversible process.'),

  (3, 'Linting TypeScript', 'hard',
   'Which lint rules improve TypeScript code quality? Discuss typescript-eslint rules such as no-explicit-any, no-floating-promises, no-unsafe-assignment, consistent-type-imports and switch-exhaustiveness-check.',
   array['typescript-eslint with type-aware linting', 'no-explicit-any limits any', 'no-floating-promises catches missing await', 'no-unsafe-* rules stop any from spreading', 'consistent-type-imports', 'switch-exhaustiveness-check supports unions', 'run in CI and adopt rules gradually'],
   'Should name several rules and explain the bugs they prevent.'),

  (3, 'Testing Types', 'hard',
   'How do you test that your types behave as intended, especially in a library? Describe type tests with tools such as tsd or expectTypeOf, and compile-failure tests with ts-expect-error.',
   array['type-level tests assert inferred types', 'expectTypeOf in Vitest and tsd', 'ts-expect-error confirms that invalid code fails to compile', 'tests for utility and generic types', 'run in CI', 'protects the public API from accidental type changes'],
   'Should describe concrete tools and the purpose of negative tests.'),

  (3, 'Typed Mocks and Testing Code', 'hard',
   'How do you write tests for TypeScript code with Jest or Vitest while keeping mocks type-safe? Discuss mocking modules, partial mocks, dependency injection and the danger of casting mocks to any.',
   array['typed mocks with vi.mocked or jest.Mocked', 'dependency injection through interfaces makes substitution easy', 'partial objects built with helpers or satisfies', 'as any hides signature changes', 'test behavior, not implementation details', 'test data builders'],
   'Should show type-safe mocking and warn against casting to any.'),

  (3, 'Code Generation from OpenAPI and GraphQL', 'hard',
   'How do code generation tools such as openapi-typescript or GraphQL Code Generator fit into a project? Discuss workflow, CI checks for outdated generated code, and the benefits and risks.',
   array['types are generated from the API schema', 'run generation in a script or on build', 'commit generated files or generate in CI', 'detect drift between schema and code', 'typed API clients', 'risks: a schema that differs from reality and very large generated files', 'keep the hand-written layer thin'],
   'Should describe a practical workflow including drift detection.'),

  (3, 'Security Beyond Types', 'hard',
   'TypeScript gives type safety but not security. Which vulnerabilities can still occur in a TypeScript application, and how do you defend against them?',
   array['types are erased at runtime', 'validate all external input', 'XSS through innerHTML or dangerouslySetInnerHTML', 'injection attacks', 'prototype pollution', 'secrets accidentally bundled into front-end code', 'vulnerable dependencies', 'enforce authentication and authorization on the server'],
   'Should name realistic vulnerabilities and concrete defenses.'),

  (3, 'Debugging: Excess Property Checks', 'hard',
   'Why does assigning an object literal with an extra property to a typed variable fail, while assigning the same object through an intermediate variable succeeds? What does this show about TypeScript?',
   array['excess property checks apply only to fresh object literals', 'structural typing otherwise allows extra properties', 'the check catches typos in literals', 'an intermediate variable is no longer fresh', 'it is not a runtime guarantee', 'exact object types need other techniques'],
   'Must explain freshness and structural typing correctly.'),

  (3, 'Debugging: Object.keys and for...in', 'hard',
   'Why does Object.keys(obj) return string[] instead of an array of the keys of obj, and how do you loop over an object with typed keys safely?',
   array['structural typing means an object may have extra keys at runtime', 'Object.keys returns string[] for that reason', 'a cast to Array<keyof T> is only safe when you know the shape', 'Object.entries and Object.fromEntries', 'for...in includes inherited keys', 'Map or a fixed key union avoids the problem'],
   'Should explain the reason and give safe alternatives.'),

  (3, 'Debugging: Optional vs undefined', 'hard',
   'What is the difference between an optional property (x?: number) and a property whose type includes undefined (x: number | undefined)? What does exactOptionalPropertyTypes change?',
   array['an optional property may be absent', 'a property typed with undefined must be present but may hold undefined', 'the in operator and Object.keys can tell them apart', 'exactOptionalPropertyTypes forbids assigning undefined to an optional property', 'matters for APIs and JSON where absence differs from undefined', 'Partial uses optional properties'],
   'Must distinguish absence from an explicit undefined value.'),

  (3, 'Behavioural: Introducing TypeScript to a Team', 'hard',
   'Tell me about a time you introduced TypeScript, stricter types or a major tooling change to a team. How did you handle disagreement and measure the result?',
   array['a specific, honest example', 'concerns such as speed and learning curve', 'an incremental rollout plan', 'training and documentation', 'metrics such as bugs found or build time', 'compromises made', 'lessons learned'],
   'This is a behavioural question. Reward specific, honest detail. A vague answer without a concrete example should score low.')
) as v(round, topic, difficulty, question_text, expected_concepts, evaluation_criteria)
where l.slug = 'typescript';