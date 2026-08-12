(* 
This is the syntax for _attaching_ data to a constructor:
*)
type shape =
	| Circle of float
	| Square of float
	| Rectangle of float * float
(*=> type shape = Circle of float | Square of float | Rectangle of float * float *)

let c = Circle 3.0
(*=> val c : shape = Circle 3. *)

let s = Square 5.0
(* val s : shape = Square 5. *)

let r = Rectangle (4.0, 6.0)
(* val r : shape = Rectangle (4., 6.) *)

(* 
A constructor is _applied_ to its payload by juxtaposition (like a function call
without parentheses): `Circle 3.0`, `Square 5.0`. For constructors that take
multiple components, the payload is a tuple, wrapped in parens: 
`Rectangle (4.0, 6.0)`.

`Rectangle` does *not* take two arguments. It takes _one_ argument, which happens
to be a pair. This matters for pattern matching: you write `Rectangle (w, h)`,
not `Rectangle w h`.
*)

(* 
To _use_ a variant value, we need a language feature that inspects a value and
dispatches on which constructor was used, binding the payload along the way.
That feature is *pattern matching*. Pattern matching also brings two compiler-
checked guarantees you will lean on heavily:
- Exhaustiveness: the compiler tracks every constructor of the variant and warns
	if your code forgets a case
- Refactor-with-the-compiler: when you add a new constructor, the compiler flags
	every site that pattern-matches on the type, giving you a punch list of places
	to update.
*)
