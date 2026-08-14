(* 
Write `safe_sqrt : float -> float option` that returns `Some (sqrt x)` for 
non-negative `x`, and `None` when `x` is negative. This is a _construction-only_ 
exercise: build an `option` value with `if/then/else`; you don't need pattern 
matching yet (that's M05).
*)
let safe_sqrt x =
	if x < 0.0 then None else Some (sqrt x)
(*=> val safe_sqrt : float -> float option = <fun> *)


(* 
Extend the `expr` type below with a `Sub` constructor that represents subtraction 
(two sub-expressions, like Add and Mul). Then construct a value representing 
`(7 - 3) - 2`.

type expr =
  | Num of int
  | Add of expr * expr
  | Mul of expr * expr
  (* add Sub here *)
*)
type expr =
  | Num of int
  | Add of expr * expr
  | Mul of expr * expr
  | Sub of expr * expr

let e = Sub(Sub (Num 7, Num 3), Num 2)
(*=> val e : expr = Sub (Sub (Num 7, Num 3), Num 2) *)
