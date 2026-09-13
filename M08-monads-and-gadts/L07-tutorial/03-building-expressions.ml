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

(* (1 + 2) * 3 = 9 *)
let e1 = Mul (Add (Int_lit 1, Int_lit 2), Int_lit 3)

(* if 1 + 2 = 3 then 100 else 200 *)
let e2 =
  If
    ( Eq_int (Add (Int_lit 1, Int_lit 2), Int_lit 3),
      Int_lit 100,
      Int_lit 200)

let _ = eval e1
(*=> - : int = 9 *)

let _ = eval e2
(*=> - : int = 100 *)

(* 
What cannot be built
*)

(* error: Add wants int expr, not bool expr *)
let bad = Add (Bool_lit true, Int_lit 1)

(* error: If wants bool expr condition *)
let bad = If (Int_lit 5, Int_lit 1, Int_lit 2)

(* error: If branches must have same type *)
let bad = If (Bool_lit true, Int_lit 1, Bool_lit false)

(* 
All three are _compile-time_ errors. A dynamically-typed interpreter would 
crash on these inputs; here, you cannot even build the input.

For a calculator that may not seem like a big deal. For a serious embedded
language with hundreds of expression nodes and many language features, the
difference is large: you can refactor the language and trust the type checker
to find every place that needs updating, rather than relying on tests to 
exercise every branch of the interpreter.
*)
