(* 
Extend the AST with unary negation. The cell below is self-contained (it 
redefines `expr`, so everything the property needs is rebound here). Three steps:

1. Add the missing `Neg` clause to `eval`.
2. Add a `Neg` case to `gen_expr`, so random trees contain negations: one `map` 
  over the sub generator.
3. Write the anchored property `test_neg_anchored`: for every generated `e`, 
  `eval (Neg e)` agrees with `-. (eval e)`. Compare with `same_float` (NaN trees 
  are common), and build the arbitrary with `QCheck.make (gen_expr 4)`.

The anchor is OCaml's own `-.`, the same move that caught the swapped `Sub`. 
Negation is _exact_ in IEEE-754 (it just flips the sign bit, even on NaN), so 
agreement should hold on every generated tree, the special values included.
*)

type expr =
  | Num of float
  | Add of expr * expr
  | Sub of expr * expr
  | Mul of expr * expr
  | Div of expr * expr
  | Neg of expr (* new *)

let rec eval = function
  | Num n -> n
  | Add (a, b) -> eval a +. eval b
  | Sub (a, b) -> eval a -. eval b
  | Mul (a, b) -> eval a *. eval b
  | Div (a, b) -> eval a /. eval b
  | Neg e -> -.(eval e)

let gen_leaf =
  QCheck.Gen.(
    oneof_weighted
      [
        ( 8,
          map (fun n -> Num n) (float_range (-100.0) 100.0)
        );
        (1, return (Num infinity));
        (1, return (Num nan));
      ])

let rec gen_expr depth =
  let open QCheck.Gen in
  if depth <= 0 then gen_leaf
  else
    let sub = gen_expr (depth - 1) in
    oneof
      [
        gen_leaf;
        map2 (fun a b -> Add (a, b)) sub sub;
        map2 (fun a b -> Sub (a, b)) sub sub;
        map2 (fun a b -> Mul (a, b)) sub sub;
        map2 (fun a b -> Div (a, b)) sub sub;
        map (fun e -> Neg e) sub;
      ]

let same_float a b =
  (Float.is_nan a && Float.is_nan b) || a = b

let test_neg_anchored =
  QCheck.Test.make ~name:"eval (Neg e) = -. (eval e)"
    ~count:1000
    (QCheck.make (gen_expr 4))
    (fun e -> same_float (eval (Neg e)) (-. (eval e)))