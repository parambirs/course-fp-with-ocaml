(* 
A tiny abstract syntax tree (AST) for OCaml itself
--------------------------------------------------

Every OCaml expression you have written so far (`5`, `x + 3`, `if y < 0 then 0
else y`, `let x = 5 in x + x`) is, internally, a value of a variant type inside
the OCaml compiler. The compiler reads source text, parses it into a tree of
constructors, and then every later stage (type checking, optimisation, code
generation) is _just_ recursive functions on that tree.

Walking an AST (writing an _evaluator_, a _type checker_, or a _pretty printer_)
needs pattern matching (module 5).

An **abstract syntax tree** is the tree-shaped data representation of a program.
"Abstract" because it throws away surface details that do not matter for meaning
(whitespace, comments, parentheses that the parser already resolved); "syntax"
because it captures the structure of how the program is written; "tree" because
nested expressions become nested constructors.

Source: (5 + 3) * 2
Tree:
       *
      / \
     +   2
    / \
   5   3
*)

(* 
1. Let's start with the smallest useful AST: integer literals and addition.
*)
type expr = Int of int | Add of expr * expr

let e1 = Int 5														(* 5 *)
let e2 = Add (Int 5, Int 3)								(* 5 + 3 *)
let e3 = Add (Add (Int 1, Int 2), Int 4)	(* (1 + 2) + 4 *)


(* 
2. Adding more operators:
*)
type expr = 
	| Int of int 
	| Add of expr * expr
	| Sub of expr * expr
	| Mul of expr * expr

let e_a = Mul (Add (Int 5, Int 3), Int 2)		(* (5 + 3) * 2 *)


(* 
3. Adding variables and `let ... in`
*)
type expr = 
	| Int of int 
	| Add of expr * expr
	| Sub of expr * expr
	| Mul of expr * expr
	| Var of string
	| Let_in of string * expr * expr

(* 
`Var` carries just a string (the name being referenced). `Let_in` carries three
pieces: the _name_ being bound, the _binding expression_ whose value gets bound
to that name, and the _body_ in which the name is in scope. 
*)

let e_let = Let_in ("x", Int 5, Add (Var "x", Int 3))		(* let x = 5 in x + 3 *)

let e_let_nested =	(* let x = 5 in let y = 10 in x + y *)
	Let_in
		( "x",
			Int 5,
			Let_in ("y", Int 10, Add (Var "x", Var "y")))

(* 
4. Adding `if`, booleans, and comparison
*)
type expr = 
	| Int of int 
	| Bool of bool
	| Add of expr * expr
	| Sub of expr * expr
	| Mul of expr * expr
	| Lt of expr * expr
	| Eq of expr * expr
	| If of expr * expr * expr	(* If (cond, then_branch, else_branch) *)
	| Var of string
	| Let_in of string * expr * expr

let e_clamp =		
	If (Lt (Var "x", Int 0), Int 0, Var "x")	(* if x < 0 then 0 else x *)

