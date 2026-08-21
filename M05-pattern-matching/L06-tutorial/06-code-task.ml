(* 
Extend `expr` with a new constructor `Sub of expr * expr` and complete `eval`'s 
`Sub` clause.
*)

type ty = T_int | T_bool

type expr =
	| Int of int
	| Bool of bool
	| Add of expr * expr
	| Sub of expr * expr	(* new! *)
	| If of expr * expr * expr
	| Var of string
	| Let_in of string * ty option * expr * expr

(* 
Function `eval`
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
	| Sub (e1, e2) -> ( (* new! *)
			match (eval env e1, eval env e2) with
			| Some (VInt a), Some (VInt b) -> Some (VInt (a - b))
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
let ex1 = Sub (Int 2, Int 3)

let _ = eval [] ex1
(*=> - : value option = Some (VInt (-1)) *)
