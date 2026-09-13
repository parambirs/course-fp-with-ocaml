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

let rec pretty : type a. a expr -> string = function
  | Int_lit n -> string_of_int n
  | Bool_lit b -> string_of_bool b
  | Add (a, b) -> "(" ^ pretty a ^ " + " ^ pretty b ^ ")"
  | Mul (a, b) -> "(" ^ pretty a ^ " * " ^ pretty b ^ ")"
  | Eq_int (a, b) -> "(" ^ pretty a ^ " = " ^ pretty b ^ ")"
  | Less (a, b) -> "(" ^ pretty a ^ " < " ^ pretty b ^ ")"
  | If (c, t, e) -> 
      "(if " ^ pretty c ^ " then " ^ pretty t ^ " else " ^ pretty e ^ ")"

let _ =
  pretty
    (If
       ( Less (Int_lit 3, Int_lit 5),
         Add (Int_lit 1, Int_lit 2),
         Mul (Int_lit 4, Int_lit 5) ))
(*=> - : string = "(if (3 < 5) then (1 + 2) else (4 * 5))" *)

(* 
Return type is always `string`, regardless of `a`; consume-a-GADT/produce-a-
fixed-type is a common pattern (hashers, size estimators, printers).

The `type a. ...` annotation is needed because we are still pattern-matching
on a GADT; OCaml needs permission to refine `a` per branch. The right-hand side
of each branch happens not to use `a`, which is fine.
*)
