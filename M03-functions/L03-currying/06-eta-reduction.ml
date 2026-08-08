(* 
When you find yourself writing `fun x -> g x` for some function `g`, you can
usually replace it with just `g`. The two are the same function: both take an
`x` and call `g` on it.

This simplification is called `eta-reduction` (after the Greek letter "eta" used
to label this rule in the _lambda calculus_). 

Lambda calculus is a minimal formal system of functions, introduced by Alonzo
Church in the 1930s, with only three constructs:
- a _variable_ (`x`),
- a _function_ (`fun x -> body`, called an _abstraction_),
- and a _function call_ (`f x`, called an _application_)

Despite this minimal vocabulary it is Turing-complete, and it is the mathematical
foundation of every functional language including OCaml.

Eta-reduction is one of three small rewriting rules that this calculus codifies
(the others are _alpha-conversion_, renaming a bound variable, and _beta-
reduction_, substituting an argument into a body).

	let f x = g x
is the same function as
	let f = g
*)

let incr x = x + 1
(*=> val incr : int -> int = <fun> *)

let f x = incr x
(*=> val f : int -> int = <fun> *)

let g = incr
(*=> val g : int -> int = <fun> *)

(* 
`f` and `g` are the same function. The right-hand form reads "g _is_ incr".
*)

(* 
Eta-reduction with `List.map`
*)
let add_ten xs = List.map ((+) 10) xs
(*=> val add_ten : int list -> int list = <fun> *)
(* 
eta-reduces to:
*)
let add_ten = List.map ((+) 10)		(* Reads cleanly: "add_ten is map with +10" *)
(*=> val add_ten : int list -> int list = <fun> *)

let _ = add_ten [ 1; 2; 3; 4 ]
(*=> - : int list = [11; 12; 13; 14] *)

(* 
The shorter form is generally preferable when it does not hurt readability. 

The caveat is _evaluation timing_. `let f = g` evaluates `g` once, at the point
of `let`; `let f x = g x` evaluates `g` at every call. For pure functions, this
is invisible. For functions that have side effects when _constructed_ (rare, but
possible with lazy values or closures over mutable state), the two are not the
same.

In everyday code, eta-reduce freely.
*)
