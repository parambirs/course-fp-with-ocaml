(* 
Extend `expr` with a new constructor `Print of expr` that represents printing 
the value of a sub-expression. Then build the AST for the program:

		let x = 10 in print x

Treat `print x` as `Print (Var "x")` (the body of the `let`).
*)
type expr = 
	| Int of int 
	| Bool of bool
	| Add of expr * expr
	| Var of string
	| Let_in of string * expr * expr
	| Print of expr

(* let x = 10 in print x *)
let e = Let_in("x", Int 10, Print (Var "x"))
