Where OCaml itself has UB
=========================

In the _safe fragment_, the four canonical memory bugs are ruled out by
construction, and even data races stay memory-safe. This lecture is the honest
boundary, in two parts.

First, the _escape hatches_. Every memory-safe language ships at least one
explicit escape from its own guarantees, and OCaml is no exception. The hatches
exist for good reasons; they are also where you can crash the runtime and 
reproduce the bug classes the rest of the language excludes. The design question
is not "should they exist?" but "how small and how obvious can the unsafe surface
be, so a code reviewer spots it instantly?"

Second, _resource safety_. Memory is not the only thing a program holds: file
descriptors, sockets, locks, and connections all have the same acquire / use / 
release lifecycle, and the same leak / double-release / use-after-release bugs. 
The garbage collector does not manage these. 

Two halves of the honest boundary
---------------------------------

- The __escape hatches__: where OCaml itself admits UB.
    - `Obj.magic`, `Marshal` with the wrong type, the FFI.
- __Resource safety:__ memory is only half the story.
    - file descriptors, sockets, locks: acquire / use / release.

Principle throughout: keep the unsafe core small and auditable.

The principle of the small escape hatch
---------------------------------------

Every memory-safe language ships an explicit escape from its own guarantees:
Rust has `unsafe`, Java has `sun.misc.Unsafe`, C# has the `unsafe` block, 
Haskell has `unsafePerformIO` and `unsafeCoerce`, Go has the `unsafe` package. 
The escape exists because some operations (interfacing with C, implementing 
collection primitives, mapping memory) genuinely require it. 

The design goal is to make the escape _small, syntactically loud, and auditable_.
OCaml's are each named to be obvious: the module is `Obj`, with one function
literally called `magic`; serialisation is `Marshal`; the C-binding keyword is
`external`. 
