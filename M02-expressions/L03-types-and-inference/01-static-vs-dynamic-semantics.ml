(* 
The earlier a bug is caught, the cheaper it is to fix: a bug a compiler reports
in milliseconds is cheaper than a bug a test discovers in minutes, which is
cheaper than a bug a user discovers in production.

OCaml lands on the _more static_ end of the spectrum. The mechanism that makes
this work without forcing you to write types everywhere is _type inference_.
Inference gives you the safety of a strong type system without the syntactic
burden of annotation.
*)

(* 
Every expression in any programming language has two kinds of meaning.
- The _static_ meaning is what you can determine without running the code: in
OCaml, the most important static fact is the expression's _type_.
- The _dynamic_ meaning is what happens when you execute the code: the _value_
it produces (and any side effects on the way).
*)
let _ = 23 + 45
(*=> - : int = 68 *)

(* 
- Static semantics: the expression has type `int`.
- Dynamic semantics: when evaluated, it produces the value `68`.
- Static catches whole classes of bug before Run.

A _type error_ is a violation of static semantics: the compiler notices a
mismatch and refuses to produce a runnable program.

A _runtime exception_ (like division by zero, or out-of-bounds array access) is
a violation of dynamic semantics: the program runs and encounters an unexpected
situation at execution time.
*)

(* 
A static error: here is a small program that does not even compile, because of
a static-semantics violation:
*)
let _ = 23 = 45.0
(*=>
Line 3, characters 13-17:
Error: The constant 45.0 has type float
       but an expression was expected of type int
*)

(* 
A dynamic check (not an error):
*)
let _ = 23 = 45
(*=> - : bool = false *)

(* 
This is the distinction worth internalising: type errors and "wrong answers" are
different categories of failures. The first is a question about the _shape_ of
your program; the second is about its _behaviour_. Static checking aims at the
first.
*)

(* 
Why catch errors statically?

- Earlier is cheaper. Compile-time bugs can't ship.
- Better localization. Compiler points at file and line.
- Fearless refactoring. Renaming a field; compiler lists every call site.
- Documentation. Types annotate the API, mechanically checked.

Cost: upfront friction. Trade fewer bugs later for more work now.
*)
