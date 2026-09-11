type _ expr =
  | Int_lit : int -> int expr
  | Bool_lit : bool -> bool expr
  | Add : int expr * int expr -> int expr
  | If : bool expr * 'a expr * 'a expr -> 'a expr

(* 
What we get: type-safe construction.
*)
let e1 : int expr = Add (Int_lit 1, Int_lit 2)
(*=> val e1 : int expr = Add (Int_lit 1, Int_lit 2) *)

let e2 = If (Bool_lit true, Int_lit 5, Int_lit 10)
(*=> val e2 : int expr = If (Bool_lit true, Int_lit 5, Int_lit 10) *)

(* 
The broken versions are caught at compile time:
*)
let bad = Add (Int_lit 1, Bool_lit true)
(*=> 
Error: This constructor has type bool expr
       but an expression was expected of type int expr
       Type bool is not compatible with type int *)

(* 
- A dynamically-typed AST raises a _runtime_ error here
- A GADT-typed AST raises a _compile_ error
*)
