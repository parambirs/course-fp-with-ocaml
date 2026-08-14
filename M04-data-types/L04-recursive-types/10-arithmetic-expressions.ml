(* 
A recursive variant can model entire mini-languages. The classic example is
arithmetic expressions: a _number_, or an _addition_ of two subexpressions, or
a _multiplication_ of two sub-expressions:
*)
type expr =
	| Num of int
	| Add of expr * expr
	| Mul of expr * expr

let e = Add (Num 3, Mul (Num 4, Num 5))		(* represents (3 + 4 * 5) *)
(*=> val e : expr = Add (Num 3, Mul (Num 4, Num 5)) *)

(* 
This same recipe (variants for the kinds of node, recursion for the nesting) is
how interpreters, parsers, type checkers, JSON representations, regex ASTs,
configuration languages, and network protocol decoders are all modelled in OCaml.
*)