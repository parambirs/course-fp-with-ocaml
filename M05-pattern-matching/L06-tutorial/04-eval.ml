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
Function 3: `eval`: Given an expression and an _environment_ mapping variable
names to values, return the value the expression reduces to.

A value is either an integer or a boolean. We model this with a new variant; we
cannot reuse OCaml's own `int` or `bool` directly, because the same `eval` has
to return both kinds of result depending on the expression. An environment is
a list of `(name, value)` pairs:
*)
type value = VInt of int | VBool of bool

type env = (string * value) list

(* 
`eval` can fail. If we ask for `Add (Bool true, Int 1)` the expression is type-
incorrect and we have no answer. So we return `value option`: `Some v` on success,
`None` on any runtime mismatch. That matches the make-illegal-states-unrepresentable
slogan: the type forces the caller to handle the failure.

We also need to look up a variable in the environment.
*)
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

let _ = eval [] example
(*=> - : value option = Some (VInt 15) *)
