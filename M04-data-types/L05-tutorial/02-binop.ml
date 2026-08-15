(* 
In previous example, we chose **one constructor per operator**: `Add`, `Sub`,
`Mul`, `Lt`, `Eq`. The alternative is **a single `Binop` constructor** that
carries an operator tag plus two sub-expressions.
*)

(* Per-operator. *)
type expr =
	| Int of int
	| Add of expr * expr
	| Sub of expr * expr
	| Mul of expr * expr
	| Lt of expr * expr
	| Eq of expr * expr

(* Single Binop, with an operator tag. *)
type op = Plus | Minus | Times | Less | Equal

type expr = Int of int | Binop of op * expr * expr

(* 
Trade-offs:
- The per-operator type is more-explicit.
- The `Binop type` is more compact. Consumers of the AST (the eval function, the
	pretty printer) match one case and dispatch on `op` internally.
- The per-operator type scales worse: adding a new operator is a new constructor
	and a new pattern-match arm everywhere.

Real OCaml compilers use the `Binop` style, with the operator (or "primitive")
tag as a richer variant. 
*)
