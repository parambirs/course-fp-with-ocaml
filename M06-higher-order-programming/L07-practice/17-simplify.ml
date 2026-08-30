(* 
Constant folding only fires when *both* operands are literals. Real optimisers 
also use algebraic identities that fire when just one operand is a particular 
literal. Write

    simplify : expr -> expr

that does everything `constant_fold` does, and in addition applies:

    e + 0 = e and 0 + e = e
    e - 0 = e
    e * 1 = e and 1 * e = e
    e * 0 = 0 and 0 * e = 0

For example, 

    simplify (Add (Mul (Var "x", Int 0), Mul (Int 1, Var "y"))) = Var "y"

: the `x * 0` collapses to `0`, the `1 * y` collapses to `y`, and then `0 + y` 
collapses to `y`.
*)
type expr =
  | Int of int
  | Var of string
  | Add of expr * expr
  | Sub of expr * expr
  | Mul of expr * expr

let rec simplify e = 
  match e with
  | Int _ | Var _ -> e
  | Add (e1, e2) -> (
      match simplify e1, simplify e2 with
      | Int n1, Int n2 -> Int (n1 + n2)
      | (r1, Int 0) | (Int 0, r1) -> r1
      | r1, r2 -> Add(r1, r2))
  | Sub (e1, e2) -> (
      match simplify e1, simplify e2 with
      | Int n1, Int n2 -> Int (n1 - n2)
      | r1, Int 0 -> r1
      | r1, r2 -> Sub(r1, r2))
  | Mul (e1, e2) -> (
      match simplify e1, simplify e2 with
      | Int n1, Int n2 -> Int (n1 * n2)
      | r1, Int 1 | Int 1, r1 -> r1
      | _, Int 0 | Int 0, _ -> Int 0
      | r1, r2 -> Mul(r1, r2))
(*=> val simplify : expr -> expr = <fun> *)

let _ = simplify (Add (Mul (Var "x", Int 0), Mul (Int 1, Var "y")))
(*=> - : expr = Var "y" *)
