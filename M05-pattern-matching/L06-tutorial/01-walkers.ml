(* 
Three walkers, each a pattern match on the same type:
- pretty: produce a string
- depth: how tall is the tree
- eval: reduce an expression to a value
*)

type ty = T_int | T_bool

type expr =
	| Int of int
	| Bool of bool
	| Add of expr * expr
	| If of expr * expr * expr
	| Var of string
	| Let_in of string * ty option * expr * expr

(* 
Six constructors. Three of them carry payloads with sub-expressions (`Add`, `If`,
`Let_in`), so they are _recursive_. The other three (`Int`, `Bool`, `Var`) are
leaves at the AST level: they carry data but no sub-expressions. 

Every walker will have one clause per constructor, three of which recurse.
*)

(* 
A small example program to test our walkers on. In OCaml syntax:

	let x : int = 10 in
	if true then x + 5 else 0

The same in our AST:
*)
let example =
	Let_in
		( "x",
			Some T_int,
			Int 10,
			If (Bool true, Add (Var "x", Int 5), Int 0) )
(*=>
val example : expr =
  Let_in ("x", Some T_int, Int 10,
   If (Bool true, Add (Var "x", Int 5), Int 0))  *)
  