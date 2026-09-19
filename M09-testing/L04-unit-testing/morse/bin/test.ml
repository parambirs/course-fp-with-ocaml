(*
To run:
- change `name` to `test` in `bin/dune`
- dune exec bin/test.exe 
*)
open OUnit2

let test_addition _ = assert_equal 4 (2 + 2)

let suite =
  "arithmetic" >::: [ "two plus two" >:: test_addition ]

let _ = run_test_tt_main suite
