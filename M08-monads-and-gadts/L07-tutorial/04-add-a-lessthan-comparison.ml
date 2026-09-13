type _ expr =
  | Int_lit : int -> int expr
  | Bool_lit : bool -> bool expr
  | Add : int expr * int expr -> int expr
  | Mul : int expr * int expr -> int expr
  | If : bool expr * 'a expr * 'a expr -> 'a expr
  | Eq_int : int expr * int expr -> bool expr
  | Less : int expr * int expr -> bool expr (* new *)

let rec eval : type a. a expr -> a = function
  | Int_lit n -> n
  | Bool_lit b -> b
  | Add (a, b) -> eval a + eval b
  | Mul (a, b) -> eval a * eval b
  | Eq_int (a, b) -> eval a = eval b
  | If (c, t, e) -> if eval c then eval t else eval e
  | Less (a, b) -> eval a < eval b  (* new *)

let _ = 
  eval 
    (If (Less (Int_lit 3, Int_lit 5), Int_lit 1, Int_lit 0))
(*=> - : int = 1 *)   (* since 3 < 5 *)

(* 
The exhaustiveness checker still works for GADTs. When you add `Less` to the type
and forget to add it to `eval`, the compiler warns about a non-exhaustive match.
This is one of the things you would lose if you encoded the AST in a dynamically-
typed way (tags plus a dictionary, say).
*)
