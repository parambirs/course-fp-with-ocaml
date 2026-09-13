(* 
Part 3: the typed interpreter
*)

(* 
Problem 8: witness-driven `let`

The tutorial's higher-order `let` evaluated by _substitution_, re-running the 
bound expression on each use. To run it exactly once, we evaluate it to a value 
and then turn that value _back_ into an expression, and the snag was knowing 
which leaf to use, `Int_lit` or `Bool_lit`. A _type witness_ (from the typed 
pretty-printer) settles it: `Let` carries an `'a ty`, and matching on it chooses 
the constructor.
*)

(* 
Implement `inject : 'a ty -> 'a -> 'a expr`, which wraps a value back into the 
AST using its witness. (`eval`'s `Let` case is already written; it evaluates the 
bound expression once and feeds it through inject.)
*)
type _ ty = T_int : int ty | T_bool : bool ty

type _ expr =
  | Int_lit : int -> int expr
  | Bool_lit : bool -> bool expr
  | Add : int expr * int expr -> int expr
  | If : bool expr * 'a expr * 'a expr -> 'a expr
  | Let : 'a ty * 'a expr * ('a expr -> 'b expr) -> 'b expr

let inject : type a. a ty -> a -> a expr =
 fun t v -> 
  match t with
  | T_int -> Int_lit v
  | T_bool -> Bool_lit v

let rec eval : type a. a expr -> a = function
  | Int_lit n -> n
  | Bool_lit b -> b
  | Add (x, y) -> eval x + eval y
  | If (c, t, e) -> if eval c then eval t else eval e
  | Let (t, e, body) ->
      let v = eval e in
      eval (body (inject t v))

(* 
In the `inject` body the witness `t` refines `a`: in the `T_int` branch 
`a = int`, so `v : int` and `Int_lit v : int expr`; in the `T_bool` branch 
`a = bool`. That refinement is exactly what tells us which constructor is 
well-typed. With `inject`, `eval`'s `Let` case evaluates the bound expression 
once (`let v = eval e`) and threads the value back through the body, so there is 
no re-evaluation and no generic "value" constructor.
*)
