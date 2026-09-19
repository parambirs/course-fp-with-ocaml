(* 
OUnit2 unit tests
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
Case 1: a leaf

The evaluator should return its carried value.
*)
open OUnit2

let test_num_leaf _ =
  assert_equal ~printer:string_of_float 3.0 (eval (Num 3.0))

(* 
Case 2: each binary operator

`Sub` gets _asymmetric_ inputs: `2.0 - 3.0`, not `3.0 - 3.0`
  - a swapped-arguments bug returns `1.0`, not `-1.0`
  - a symmetric input like `3.0 - 3.0` will not catch this bug
*)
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
    (eval (Add (Num 1.0, Num 2.0)))

(* 
Case 3: nested expressions

The recursion is its own thing to test. A forgot-to-recurse typo 
(`eval a *. eval a`) fails here.
*)
let test_nested _ =
  (* (1 + 2) * (4 - 0.5) = 3 * 3.5 = 10.5 *)
  let expr =
    Mul (Add (Num 1.0, Num 2.0), Sub (Num 4.0, Num 0.5))
  in
  assert_equal ~printer:string_of_float 10.5 (eval expr)

(* 
Case 4: division by zero

In IEEE-754 float, `1.0 /. 0.0` is `infinity`, not an exception.
A future "raise on zero" guard makes this case fail - the desired signal: 
someone changed the contract.
*)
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
