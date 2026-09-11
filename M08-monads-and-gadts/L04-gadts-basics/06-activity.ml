(* 
The lecture's `expr` has `Int_lit`, `Bool_lit`, `Add`, `If`. Add a constructor 
`Is_zero : int expr -> bool expr` (true when its `int expr` evaluates to 0) and 
extend `eval` to handle it. It takes an `int expr` but produces a `bool expr`.
*)

type _ expr =
  | Int_lit : int -> int expr
  | Bool_lit : bool -> bool expr
  | Add : int expr * int expr -> int expr
  | If : bool expr * 'a expr * 'a expr -> 'a expr
  | Is_zero : int expr -> bool expr

let rec eval : type a. a expr -> a = function
  | Int_lit n -> n
  | Bool_lit b -> b
  | Add (a, b) -> eval a + eval b
  | If (c, t, e) -> if eval c then eval t else eval e
  | Is_zero n -> if (eval n) = 0 then true else false

(* reference solution *)
let rec eval : type a. a expr -> a = function
  | Int_lit n -> n
  | Bool_lit b -> b
  | Add (a, b) -> eval a + eval b
  | If (c, t, e) -> if eval c then eval t else eval e
  | Is_zero n -> eval n = 0

let _ =
  eval
    (If
       ( Is_zero (Add (Int_lit 2, Int_lit (-2))),
         Int_lit 1,
         Int_lit 0 ))
(*=> - : int = 1 *)
