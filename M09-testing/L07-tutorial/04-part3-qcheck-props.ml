(* 
QCheck properties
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
A generator for `expr`

`expr` is not a built-in type, so QCheck does not have a generator out of the
box. 

For _leaves_, we need to ensure that the generator visits `infinity` and `nan`.
`float_range` never would.
*)
let gen_leaf =
  QCheck.Gen.(
    oneof_weighted
      [
        ( 8,
          map (fun n -> Num n) (float_range (-100.0) 100.0)
        );
        (1, return (Num infinity));
        (1, return (Num nan))
      ])

(* 
For the recursive case, we need to limit recursion depth so we do not generate
infinite trees.
*)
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
      ]

(* 
Counterexamples need to be _readable_, so before wrapping the generator up we 
write a printer that renders an `expr` back as source. `QCheck.make` then turns
the generator into an `arbitrary` (usable with `QCheck.Test.make`), with the
printer attached for failure messages:
*)
let rec expr_str = function
  | Num n -> Printf.sprintf "%g" n
  | Add (a, b) ->
      "(" ^ expr_str a ^ " + " ^ expr_str b ^ ")"
  | Sub (a, b) ->
      "(" ^ expr_str a ^ " - " ^ expr_str b ^ ")"
  | Mul (a, b) ->
      "(" ^ expr_str a ^ " * " ^ expr_str b ^ ")"
  | Div (a, b) ->
      "(" ^ expr_str a ^ " / " ^ expr_str b ^ ")"

let _ = expr_str (Mul (Num 0.0, Div (Num 1.0, Num 0.0)))
(*=> "(0 * (1 / 0))" *)

let arb_expr = QCheck.make ~print:expr_str (gen_expr 4)

(* 
One thing we deliberately leave off: a `~shrink`. A `QCheck.make` generator
carries no shrinker unless you attach one, so a failing `expr` would be reported
verbatim.
*)

(* 
Property 1: `eval` terminates and returns a `float`

The point of this property is that the test fails if `eval` _raises_ on any
generated input. This is sometimes called the _liveness_ property: "the function
makes progress, on any input". Many real-world bugs at the API boundary 
(unhandled NaN, stack overflow on deep recursion) get caught by exactly this
style of property.
*)
let test_eval_terminates =
  QCheck.Test.make ~name:"eval returns a float on any expr"
    ~count:1000 arb_expr (fun e ->
      let _ : float = eval e in
      true)

let () =
  QCheck_runner.run_tests_main 
    [ test_eval_terminates ]

(* 
Property 2: identity laws

`Add (Num 0.0, e)` should evaluate to the same value as `e`. Similarly 
`Mul (Num 1.0, e)` should give `e`.

Both rewrites are _exact_ in IEEE-754: `0.0 +. v` and `1.0 *. v` return `v`'s
value unchanged for every `v`, including infinities. The caveat is `NaN`: 
`1.0 *. nan` is `nan`, and NaN is not equal to itself, so `nan = nan` is `false`.

*)
let same_float a b =
  (Float.is_nan a && Float.is_nan b) || a = b

let test_add_identity =
  QCheck.Test.make ~name:"0 + e = e" ~count: 1000 arb_expr
    (fun e -> same_float (eval (Add (Num 0.0, e))) (eval e))

let test_mul_identity =
  QCheck.Test.make ~name:"1 * e = e" ~count: 1000 arb_expr
    (fun e -> same_float (eval (Mul (Num 1.0, e))) (eval e))

let () = 
  QCheck_runner.run_tests_main 
    [ test_add_identity; test_mul_identity ]

(* 
Property 3: distributivity (carefully)

`Mul (a, Add (b, c))` should equal `Add (Mul (a, b), Mul (a, c))` in maths. Here,
float algebra breaks: addition and multiplication are individually exact-
commutative in IEEE-754, but _distributing_ a multiplication recomputes the same
value along two differently-rounded routes, and the two results disagree for
many inputs. So we write the property as an _approximate_ equality.

The threshold (`1e-6` of the magnitude plus a small absolute floor) is a typical
pattern for float comparison: equal if the relative error is small _or_ if both
sides are small.

The first line of the body restricts the property's _domain_, and the restriction
is not cosmetic: distributivity fails outside the finite range. 
Take `a = Num infinity, b = Num2., c = Num (-1)`: the left route is 
`infinity *. 1. = infinity`, which the expansion is `infinity +. neg_infinity = nan`.
*)
let test_distributes_approx =
  QCheck.Test.make ~name:"Mul distributes over Add (approx)"
    ~count:1000
    QCheck.(triple arb_expr arb_expr arb_expr)
    (fun (a, b, c) ->
      let lhs = eval (Mul (a, Add (b, c))) in
      let rhs = eval (Add (Mul (a, b), Mul (a, c))) in
      (not (Float.is_finite lhs && Float.is_finite rhs))
      ||
      let denom = max (abs_float lhs) (abs_float rhs) in
      abs_float (lhs -. rhs) <= (1e-6 *. denom) +. 1e-9)

let () = 
  QCheck_runner.run_tests_main 
    [ test_distributes_approx ]
