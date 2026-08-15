(* 
The "may or may not be there" is exactly what `option` is for. We add a `ty`
type for the small set of types our AST knows about, and weave a `ty option`
into the `Let_in` payload:
*)
type ty = T_int | T_bool

type expr = 
	| Int of int 
	| Bool of bool
	| Add of expr * expr
	| Var of string
	| Let_in of string * ty option * expr * expr

(* let x = 5 in x + 3 *)
let e_unannotated =
	Let_in ("x", None, Int 5, Add (Var "x", Int 3))

(* let x : int = 5 in x + 3 *)
let e_annotated =
	Let_in ("x", Some T_int, Int 5, Add (Var "x", Int 3))

