type ty = T_int | T_bool

type expr =
	| Int of int
	| Bool of bool
	| Add of expr * expr
	| If of expr * expr * expr
	| Var of string
	| Let_in of string * ty option * expr * expr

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

(* 
Function 3: `eval`
*)
type value = VInt of int | VBool of bool

type env = (string * value) list

let rec lookup x (e : env) =
	match e with
	| [] -> None
	| (k, v) :: rest -> 
			if x = k then Some v else lookup x rest
(*=> val lookup : string -> env -> value option = <fun> *)

let rec eval (env : env) e =
	match e with
	| Int n -> Some (VInt n)
	| Bool b -> Some (VBool b)
	| Add (e1, e2) -> (
			match (eval env e1, eval env e2) with
			| Some (VInt a), Some (VInt b) -> Some (VInt (a + b))
			| _ -> None)
	| If (c, t, f) -> (
			match (eval env c) with
			| Some (VBool true) -> eval env t
			| Some (VBool false) -> eval env f
			| _ -> None)
	| Var x -> lookup x env
	| Let_in (x, _, e1, e2) -> (
			match eval env e1 with
			| Some v -> eval ((x, v) :: env) e2
			| None -> None)
(*=> val eval : env -> expr -> value option = <fun> *)

(* 
Examples
========
*)
let ex1 = Add (Int 2, Int 3)

let _ = pretty ex1
(*=> - : string = "(2 + 3)" *)

let _ = eval [] ex1
(*=> - : value option = Some (VInt 5) *)


let ex2 = Let_in ("x", None, Int 10, Add (Var "x", Int 1))

let _ = pretty ex2
(*=> - : string = "(let x = 10 in (x + 1))" *)

let _ = eval [] ex2
(*=> - : value option = Some (VInt 11) *)


let ex3 = If (Bool true, Int 42, Add (Int 1, Int 1))

let _ = pretty ex3
(*=> - : string = "(if true then 42 else (1 + 1))" *)

let _ = eval [] ex3
(*=> - : value option = Some (VInt 42) *)


(* 
When `eval` returns `None`
--------------------------
The interpreter is total in the sense that it never raises an exception, but it
does report failure with `None`. There are two ways for an `expr` to fail at
runtime: a value of the wrong _kind_ in an operator position, and a `Var` whose
name is unbound in the current environment.
*)
let bad1 = Add (Bool true, Int 1)

let _ = pretty bad1
(*=> - : string = "(true + 1)" *)

let _ = eval [] bad1
(*=> - : value option = None

`Add` expects two `VInt` payloads, and the first sub-expression evaluates to a
`VBool`.
*)

let bad2 = Var "y"

let _ = pretty bad2
(*=> - : string = "y" *)

let _ = eval [] bad2
(*=> - : value option = None 

`lookup "y" []` walks the empty environment and returns `None`.
*)


let bad3 = If (Int 1, Int 42, Int 0)

let _ = pretty bad3
(*=> - : string = "(if 1 then 42 else 0)" *)

let _ = eval [] bad3
(*=> - : value option = None 

The condition is an integer, not a boolean.
*)
