(* 
Part 4: a deliberately buggy implementation
*)
type expr =
  | Num of float
  | Add of expr * expr
  | Sub of expr * expr
  | Mul of expr * expr
  | Div of expr * expr

(* 
Suppose someone "refactors" `eval` and introduces a bug: they confuse left and
right operand in `Sub`:
*)
let rec bad_eval = function
  | Num n -> n
  | Add (a, b) -> eval a +. eval b
  | Sub (a, b) -> eval b -. eval a (* SWAPPED! *)
  | Mul (a, b) -> eval a *. eval b
  | Div (a, b) -> eval a /. eval b

let _ = bad_eval (Sub (Num 2.0, Num 3.0))
(* = 1., should be -1. *)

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

let arb_expr = QCheck.make ~print:expr_str (gen_expr 4)

let test_eval_terminates =
  QCheck.Test.make ~name:"eval returns a float on any expr"
    ~count:1000 arb_expr (fun e ->
      let _ : float = eval e in
      true)

let same_float a b =
  (Float.is_nan a && Float.is_nan b) || a = b

let test_add_identity =
  QCheck.Test.make ~name:"0 + e = e" ~count: 1000 arb_expr
    (fun e -> same_float (eval (Add (Num 0.0, e))) (eval e))

let test_mul_identity =
  QCheck.Test.make ~name:"1 * e = e" ~count: 1000 arb_expr
    (fun e -> same_float (eval (Mul (Num 1.0, e))) (eval e))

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
    [ test_eval_terminates;
      test_add_identity; test_mul_identity;
      test_distributes_approx;  
    ]

(* 
Deliberately buggy eval:

The OUnit2 cases catch it twice: on `sub` itself and on `nested`, whose tree
contains a `Sub` node:

    ..F..F.
    ==============================================================
    Error: expr evaluator:1:binary operators:1:sub.

    expected: -1. but got: 1.
    --------------------------------------------------------------
    ==============================================================
    Error: expr evaluator:2:nested.

    expected: 10.5 but got: -10.5
    --------------------------------------------------------------

The most specific failing case is where to look: `nested` fails only because it
contains a `Sub`, while `sub` isolates the operator. `Sub` is producing the
negative of the right answer, so the arguments are probably swapped.
*)

(*
**The QCheck properties are all blind to it!**

- Termination doesn't care what `Sub` returns
- The identity laws never build a `Sub` node of their own, and inside the 
  generated `e` the swap happens identically on both sides of the comparison.
- Distributivity compares two arrangements of the _same_ evaluator against
  itself, so a bug that is consistent on both routes slips through.

A property that never pins the result to something _outside_ the function under
test cannot see this bug.
*)

(* 
Suppose we try a Sub-specific property:
*)
let test_sub_antisymmetric =
  QCheck.Test.make ~name:"Sub (a, b) = -(Sub (b, a))"
    QCheck.(pair arb_expr arb_expr)
    (fun (a, b) ->
      same_float
        (bad_eval (Sub (a, b)))
        (-.bad_eval (Sub (b, a))))

let () = 
  QCheck_runner.run_tests_main 
    [ test_sub_antisymmetric ]
(*=> = 0: it passes, on the BUGGY eval *)

(* 
This property _does not catch the bug_, because the bug _swaps the operands of
Sub_, and the property is symmetric under that swap. This is a real and useful
warning sign: a property whose _form_ is symmetric in the inputs cannot catch
a bug that swaps those inputs.

A better property _anchors_ the result to a reference outside the evaluator: the
OCaml `-.` operator itself.
*)
let test_sub_matches_minus =
  QCheck.Test.make
    ~name:"Sub (Num a, Num b) evaluates to a -. b"
    QCheck.(
      pair
        (float_range (-100.0) 100.0)
        (float_range (-100.0) 100.0))
      (fun (a, b) -> bad_eval (Sub (Num a, Num b)) = a -. b)

let () = 
  QCheck_runner.run_tests_main 
    [ test_sub_matches_minus ]
(*=> = 1, it FAILS *)
