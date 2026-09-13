type _ expr =
  | Int_lit : int -> int expr
  | Bool_lit : bool -> bool expr
  | Add : int expr * int expr -> int expr
  | Mul : int expr * int expr -> int expr
  | If : bool expr * 'a expr * 'a expr -> 'a expr
  | Eq_int : int expr * int expr -> bool expr

let rec eval : type a. a expr -> a = function
  | Int_lit n -> n
  | Bool_lit b -> b
  | Add (a, b) -> eval a + eval b
  | Mul (a, b) -> eval a * eval b
  | Eq_int (a, b) -> eval a = eval b
  | If (c, t, e) -> if eval c then eval t else eval e

(* 
`type a. a expr -> a`: for any `a`, an `a expr` evaluates to `a`.

What each branch refines:
- `Int_lit n -> n`: `a = int`; return type is `int`
- `Bool_lit b -> b`: `a = bool`: return type is `bool`
- `Add` and `Mul`: `a = int`, returning the int result
- `Eq_int`: `a = bool`, returning the comparison result
- `If`: `a` unchanged; both branches evaluate to `a`

Without GADTs you cannot write this evaluator: an ordinary variant cannot encode
that `Eq_int` returns `bool` while `Add` returns `int`.
*)
