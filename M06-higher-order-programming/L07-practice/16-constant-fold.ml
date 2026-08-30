(* 
Part 3: optimising a syntax tree
*)

(* 
Write a function

    constant_fold : expr -> expr

that replaces any subexpression whose operands are both integer literals with the 
computed literal, working bottom-up. Variables (and any operator with a variable 
somewhere underneath) stay. For example, 
    
    constant_fold (Mul (Add (Int 5, Int 3), Int 2)) = Int 16

, while 
    
    constant_fold (Add (Mul (Int 2, Int 3), Var "x")) = Add (Int 6, Var "x") 

(the `2 * 3` folds to 6, but the `+ x` stays because `x` is not known).

The shape: recurse into both children _first_, then look at what they reduced 
to. If both are `Int`, compute the result; otherwise rebuild the node with the 
simplified children.
*)
type expr =
  | Int of int
  | Var of string
  | Add of expr * expr
  | Sub of expr * expr
  | Mul of expr * expr

let rec constant_fold e = 
  match e with
  | Int _ | Var _ -> e
  | Add (e1, e2) -> (
      let r1, r2 = (constant_fold e1, constant_fold e2) in
      match r1, r2 with
      | Int n1, Int n2 -> Int (n1 + n2)
      | _, _ -> Add(r1, r2))
  | Sub (e1, e2) -> (
      let r1, r2 = (constant_fold e1, constant_fold e2) in
      match r1, r2 with
      | Int n1, Int n2 -> Int (n1 - n2)
      | _, _ -> Sub(r1, r2))
  | Mul (e1, e2) -> (
      let r1, r2 = (constant_fold e1, constant_fold e2) in
      match r1, r2 with
      | Int n1, Int n2 -> Int (n1 * n2)
      | _, _ -> Mul(r1, r2))


let _ = constant_fold (Mul (Add (Int 5, Int 3), Int 2))
(*=> - : expr = Int 16 *)

let _ = constant_fold (Add (Mul (Int 2, Int 3), Var "x"))
(*=> - : expr = Add (Int 6, Var "x") *)

(* Reference solution *)
let rec constant_fold e =
  match e with
  | Int _ | Var _ -> e
  | Add (a, b) ->
      (match constant_fold a, constant_fold b with
       | Int x, Int y -> Int (x + y)
       | a', b' -> Add (a', b'))
  | Sub (a, b) ->
      (match constant_fold a, constant_fold b with
       | Int x, Int y -> Int (x - y)
       | a', b' -> Sub (a', b'))
  | Mul (a, b) ->
      (match constant_fold a, constant_fold b with
       | Int x, Int y -> Int (x * y)
       | a', b' -> Mul (a', b'))