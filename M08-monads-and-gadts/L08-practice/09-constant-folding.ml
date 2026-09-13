(* 
Problem 9: constant folding

A `simplify` pass folds constant subexpressions (`1 + 2` becomes `3`) and prunes 
`if`s whose condition is already known, leaving everything else unchanged. Its 
type captures that it _preserves_ the expression's type: an `'a expr` simplifies 
to an `'a expr`.
*)

type _ expr =
  | Int_lit : int -> int expr
  | Bool_lit : bool -> bool expr
  | Add : int expr * int expr -> int expr
  | Mul : int expr * int expr -> int expr
  | Eq_int : int expr * int expr -> bool expr
  | If : bool expr * 'a expr * 'a expr -> 'a expr

let rec eval : type a. a expr -> a = function
  | Int_lit n -> n
  | Bool_lit b -> b
  | Add (x, y) -> eval x + eval y
  | Mul (x, y) -> eval x * eval y
  | Eq_int (x, y) -> eval x = eval y
  | If (c, t, e) -> if eval c then eval t else eval e

(* 
Implement `simplify`. Fold `Add`, `Mul`, and `Eq_int` when both operands are 
literals; reduce `If` when the condition folds to a `Bool_lit`; otherwise rebuild 
the node from its simplified parts.
*)

let rec simplify : type a. a expr -> a expr =
  fun e -> match e with
  | Int_lit n -> Int_lit n
  | Bool_lit b -> Bool_lit b
  | Add (a, b) -> 
      (match simplify a, simplify b with
      | Int_lit a, Int_lit b -> Int_lit (a + b)
      | a', b' -> Add (a', b'))
  | Mul (a, b) -> 
      (match simplify a, simplify b with
      | Int_lit a, Int_lit b -> Int_lit (a * b)
      | a', b' -> Mul (a', b'))
  | Eq_int (a, b) -> 
      (match simplify a, simplify b with
      | Int_lit a, Int_lit b -> Bool_lit (a = b)
      | a', b' -> Eq_int (a', b'))
  | If (c, t, f) ->
      (match simplify c with
      | Bool_lit true -> simplify t
      | Bool_lit false -> simplify f
      | c' -> If (c', simplify t, simplify f)) 

(* reference solution *)
let rec simplify : type a. a expr -> a expr = function
  | Int_lit n  -> Int_lit n
  | Bool_lit b -> Bool_lit b
  | Add (x, y) ->
      (match simplify x, simplify y with
       | Int_lit a, Int_lit b -> Int_lit (a + b)
       | x', y' -> Add (x', y'))
  | Mul (x, y) ->
      (match simplify x, simplify y with
       | Int_lit a, Int_lit b -> Int_lit (a * b)
       | x', y' -> Mul (x', y'))
  | Eq_int (x, y) ->
      (match simplify x, simplify y with
       | Int_lit a, Int_lit b -> Bool_lit (a = b)
       | x', y' -> Eq_int (x', y'))
  | If (c, t, e) ->
      (match simplify c with
       | Bool_lit true  -> simplify t
       | Bool_lit false -> simplify e
       | c' -> If (c', simplify t, simplify e))

(* 
Every branch returns an expression of the _same_ index it received (`Add` stays 
`int expr`, `Eq_int` stays `bool expr`), so the type `'a expr -> 'a expr` holds 
throughout: the optimiser cannot accidentally change a program's type. With 
warning 4 enabled (off by default; pass `-w +4`), OCaml would flag the inner 
matches as "fragile": the catch-all `x', y'` would keep absorbing cases if new 
constructors were added to `expr`. That is a fair caution for production code; 
for this fixed little language it is harmless.
*)
