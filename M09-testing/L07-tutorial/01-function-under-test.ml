(* 
A five-constructor arithmetic AST over floats:
*)
type expr =
  | Num of float
  | Add of expr * expr
  | Sub of expr * expr
  | Mul of expr * expr
  | Div of expr * expr

let rec eval = function
  | Num n -> n
  | Add (a, b) -> eval a +. eval b
  | Sub (a, b) -> eval a -. eval b
  | Mul (a, b) -> eval a *. eval b
  | Div (a, b) -> eval a /. eval b

(* 
Testing this well takes more than one assertion. Each operator is a separate
place a bug could hide. The recursion is a separate mechanism that could itself
be wrong (off-by-one on which sub-expressions goes left). And `Div` introduces
a numerical edge case (division by zero, infinity, NaN) that needs explicit
thought.
*)
