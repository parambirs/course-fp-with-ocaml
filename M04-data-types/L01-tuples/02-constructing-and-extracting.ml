(* 
Construction: write the components inside parentheses, separated by commas.
*)
let p = (10, 20)
(*=> val p : int * int = (10, 20) *)

(* 
Extraction: for pairs, OCaml's standard library gives you two convenience functions.
`fst` returns the first component of a pair; `snd` returns the second. They are
polymorphic: they work on any pair, regardless of the types of the two components.
*)
let _ = fst p
(*=> - : int = 10 *)

let _ = snd p
(*=> - : int = 20 *)

(* 
For triples and larger, OCaml expects you to _destructure_.
*)
let x, y, z = (1, 2, 3)

let _ = x
(*=> - : int = 1 *)

let _ = y
(*=> - : int = 2 *)

let _ = z
(*=> - : int = 3 *)

(* 
The thing to the left (`let x, y, z = `) is called a _pattern_. For tuples,
the pattern is `(x, y)` or `(x, y, z)`, with one name (or `_`) per component.
OCaml matches the right-hand side against this pattern and binds each name
to the corresponding component.

If the pattern's arity does not match the value's arity, the compiler complains
at _compile time_, not at runtime. You cannot get into a situation where the 
code compiles but then crashes because you destructured the wrong shape.

The underscore `_` in a pattern means "match anything here, but do not bind a
name to it".
*)

(* 
If you want only the first component of a triple, write:
*)
let x, _, _ = (1, "two", 3.0)
(*=> val x : int = 1 *)

(* 
This is the standard way to project out a single component of a larger tuple.
*)