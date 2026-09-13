(* 
The starter `expr` type already has a `Sub : int expr * int expr -> int expr` 
constructor for subtraction. Complete `eval_arith` so that the `Int_lit`, `Add`, 
and `Sub` cases evaluate correctly.
*)

type _ expr =
  | Int_lit : int -> int expr
  | Add : int expr * int expr -> int expr
  | Sub : int expr * int expr -> int expr

let rec eval_arith : type a. a expr -> a = function
  | Int_lit n -> n
  | Add (a, b) -> eval_arith a + eval_arith b
  | Sub (a, b) -> eval_arith a - eval_arith b

