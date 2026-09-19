(* 
OUnit2 unit tests
*)
type expr =
  | Num of float
  | Add of expr * expr
  | Sub of expr * expr
  | Mul of expr * expr
  | Div of expr * expr

(* let rec eval = function
  | Num n -> n
  | Add (a, b) -> eval a +. eval b
  | Sub (a, b) -> eval a -. eval b
  | Mul (a, b) -> eval a *. eval b
  | Div (a, b) -> eval a /. eval b *)

(* buggy implementation! *)
let rec eval = function
  | Num n -> n
  | Add (a, b) -> eval a +. eval b
  | Sub (a, b) -> eval b -. eval a (* SWAPPED! *)
  | Mul (a, b) -> eval a *. eval b
  | Div (a, b) -> eval a /. eval b

open OUnit2

let test_num_leaf _ =
  assert_equal ~printer:string_of_float 3.0 (eval (Num 3.0))

let test_add _ =
  assert_equal ~printer:string_of_float 5.0
    (eval (Add (Num 2.0, Num 3.0)))

let test_sub _ =
  assert_equal ~printer:string_of_float (-1.0)
    (eval (Sub (Num 2.0, Num 3.0)))

let test_mul _ =
  assert_equal ~printer:string_of_float 6.0
    (eval (Mul (Num 2.0, Num 3.0)))

let test_div _ =
  assert_equal ~printer:string_of_float 0.5
    (eval (Div (Num 1.0, Num 2.0)))

let test_nested _ =
  (* (1 + 2) * (4 - 0.5) = 3 * 3.5 = 10.5 *)
  let expr =
    Mul (Add (Num 1.0, Num 2.0), Sub (Num 4.0, Num 0.5))
  in
  assert_equal ~printer:string_of_float 10.5 (eval expr)

let test_div_by_zero _ =
  assert_equal ~printer:string_of_float infinity
    (eval (Div (Num 1.0, Num 0.0)))

let suite =
  "expr evaluator"
  >:::  [
          "leaf" >:: test_num_leaf;
          "binary operators"
          >::: [
                  "add" >:: test_add;
                  "sub" >:: test_sub;
                  "mul" >:: test_mul;
                  "div" >:: test_div;
                ];
          "nested" >:: test_nested;
          "edges"
          >:::  [
                  "division by zero produces infinity"
                  >:: test_div_by_zero;
                ];
        ]

let () = run_test_tt_main suite

(* 
QCheck properties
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
(* 
let () =
  QCheck_runner.run_tests_main 
    [ test_eval_terminates ] *)

let same_float a b =
  (Float.is_nan a && Float.is_nan b) || a = b

let test_add_identity =
  QCheck.Test.make ~name:"0 + e = e" ~count: 1000 arb_expr
    (fun e -> same_float (eval (Add (Num 0.0, e))) (eval e))

let test_mul_identity =
  QCheck.Test.make ~name:"1 * e = e" ~count: 1000 arb_expr
    (fun e -> same_float (eval (Mul (Num 1.0, e))) (eval e))

(* let () = 
  QCheck_runner.run_tests_main 
    [ 
      test_eval_terminates;
      test_add_identity; test_mul_identity 
    ] *)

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
    [ 
      test_eval_terminates;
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

**The QCheck properties are all blind to it!**
*)
