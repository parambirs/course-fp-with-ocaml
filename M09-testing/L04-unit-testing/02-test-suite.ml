open OUnit2

let test_addition _ = assert_equal 4 (2 + 2)

let suite =
  "arithmetic" >::: [ "two plus two" >:: test_addition ]

let _ = run_test_tt_main suite

(* 
- `assert_equal expected actual` is the comparison (expected first, so the failure
message "expected E, got A" reads correctly).
- `"name" >:: case` makes one named case; `"name" >::: [ ... ]` collects cases
  into a named suite (two colons, one case; three colons, a list).
- `run_test_tt_main` runs the suite and prints a report: a dot per pass, an `F`
  per failure, a count at the end.

A note on failure messages: `assert_equal` has no generic way to print arbitrary
OCaml values, so a bare failure says "expected ... got ..." with no values.
Pass `~printer` and it becomes useful: 
    `assert_equal ~printer:string_of_int 4 (2 + 2)`
*)
