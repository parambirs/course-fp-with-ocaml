(* 
Part 2: unit tests
*)

(* 
Problem 5: OUnit2 tests for `to_binary`

`to_binary n` renders a non-negative integer in base 2 as a string, and rejects 
negative input:
*)
let to_binary n =
  if n < 0 then invalid_arg "to_binary: negative"
  else if n = 0 then "0"
  else
    let rec go n acc =
      if n = 0 then acc
      else go (n / 2) (string_of_int (n mod 2) ^ acc)
    in
    go n ""

(* 
Fill in the OUnit2 suite below with example cases (use `assert_equal ~printer` 
so a failure prints the strings) and one `assert_raises` case for the negative 
input. The checker runs the suite.

Add test cases to `suite_binary to_binary`. Use the supplied function. Include 
zero, one, a positive number with several binary digits, and a negative-input 
exception case.
*)
open OUnit2

let suite_binary to_binary =
  "to_binary"
  >::: 
    [ (* Add the requested cases, calling the supplied to_binary. *)
      ("zero" >:: fun _ ->
          assert_equal "0" (to_binary 0));
      ("one" >:: fun _ ->
          assert_equal "1" (to_binary 1));
      ("sixteen" >:: fun _ ->
          assert_equal "10000" (to_binary 16));
      ("raises" >:: fun _ ->
          assert_raises (Invalid_argument "to_binary: negative")
          (fun () -> to_binary (-1)));
    ]

(* reference solution *)
let suite_binary to_binary =
  "to_binary"
  >::: [
         ( "zero" >:: fun _ ->
           assert_equal
             ~printer:(fun s -> s)
             "0" (to_binary 0) );
         ( "one" >:: fun _ ->
           assert_equal
             ~printer:(fun s -> s)
             "1" (to_binary 1) );
         ( "six" >:: fun _ ->
           assert_equal
             ~printer:(fun s -> s)
             "110" (to_binary 6) );
         ( "thirteen" >:: fun _ ->
           assert_equal
             ~printer:(fun s -> s)
             "1101" (to_binary 13) );
         ( "negative raises" >:: fun _ ->
           assert_raises
             (Invalid_argument "to_binary: negative")
             (fun () -> to_binary (-1)) );
       ]
