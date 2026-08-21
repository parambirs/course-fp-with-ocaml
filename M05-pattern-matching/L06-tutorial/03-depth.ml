type ty = T_int | T_bool

type expr =
	| Int of int
	| Bool of bool
	| Add of expr * expr
	| If of expr * expr * expr
	| Var of string
	| Let_in of string * ty option * expr * expr

(* 
A small example program to test our walkers on. In OCaml syntax:
	let x : int = 10 in
	if true then x + 5 else 0
*)
let example =
	Let_in
		( "x",
			Some T_int,
			Int 10,
			If (Bool true, Add (Var "x", Int 5), Int 0) )

(* 
Function 2: `depth`: returns the height of the AST. The three leaf constructors
all return `1`.
*)
let rec depth = function
	| Int _ | Bool _ | Var _ -> 1
	| Add (e1, e2) -> 1 + max (depth e1) (depth e2)
	| If (c, t, f) -> 1 + max (depth c) (max (depth t) (depth f))
	| Let_in (_, _, e1, e2) -> 1 + max (depth e1) (depth e2)
(*=> val depth : expr -> int = <fun> *)

let _ = depth example
(*=> - : int = 4 *)
