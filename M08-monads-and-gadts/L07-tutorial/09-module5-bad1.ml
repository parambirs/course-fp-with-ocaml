(* 
Closing the loop: `bad1` from the module 5 tutorial
*)

(* Module 5 tutorial: ordinary-variant AST *)
type expr =
  | Int of int
  | Bool of bool
  | Add of expr * expr

let bad1 = Add (Bool true, Int 1)
(*
let _ = eval [] bad1  (* = None at runtime *)
*)

(* 
In the module 5 tutorial, this compiles fine. The `eval` function returns `None`
_at runtime_ because the nested match falls through.

The compiler had no way to notice the mistake.
*)

(* 
With a GADT-typed AST, `bad1` is a compile error
*)
type _ expr =
  | Int_lit : int -> int expr
  | Bool_lit : bool -> bool expr
  | Add : int expr * int expr -> int expr

(* Try to construct the Module 5 tutorial's bad1: *)
let bad1 = Add (Bool_lit true, Int_lit 1)
(*=> 
Error: This constructor has type bool expr
       but an expression was expected of type int expr
       Type bool is not compatible with type int *)

(* 
This is the long-promised payoff. The Module 5 tutorial had to live with 
`eval [] bad1 = None` at runtime because ordinary variants lump all expression
shapes into one type. The GADT-typed version indexes `expr` by what it produces
(`int` vs `bool`). With that indexing, the construction `Add (Bool_lit true, _)`
is ill-typed: the compiler sees that the first argument's type does not match
what `Add` wants, and refuses.

The lesson of this module: monads handle what the type system cannot see. The
two are complementary, and together they shrink the runtime failure surface of
a typed interpreter to the genuine impossibles (divisor zero, missing key) that
no static check can prevent.
*)
