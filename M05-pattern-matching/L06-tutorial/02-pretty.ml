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
Function 1: `pretty` - A pretty printer turns an `expr` back into a string.
*)
let pretty_ty = function
	| T_int -> "int"
	| T_bool -> "bool"
(*=> val pretty_ty : ty -> string = <fun> *)

let rec pretty = function
	| Int n -> string_of_int n
	| Bool b -> string_of_bool b
	| Add (e1, e2) ->
			"(" ^ pretty e1 ^ " + " ^ pretty e2 ^ ")"
	| If (c, t, f) ->
			"(if " ^ pretty c ^ " then " ^ pretty t ^ " else " ^ pretty f ^ ")"
	| Var x -> x
	| Let_in (x, ty_opt, e1, e2) ->
			let annot =
				match ty_opt with
				| None -> ""
				| Some ty -> " : " ^ pretty_ty ty
			in
			"(let " ^ x ^ annot ^ " = " ^ pretty e1 ^ " in " ^ pretty e2 ^ ")"
(*=> val pretty : expr -> string = <fun> *)

let _ = pretty example
(*=> - : string = "(let x : int = 10 in (if true then (x + 5) else 0))" *)