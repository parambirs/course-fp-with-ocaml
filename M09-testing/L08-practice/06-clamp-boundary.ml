(* 
Problem 6: boundary tests for `clamp`
*)
let clamp lo hi x =
  if x < lo then lo else if x > hi then hi else x

(* 
A property checks a fact over _random_ inputs; unit tests are where you nail 
down the **boundaries** by hand. Write an OUnit2 suite with one case for each 
path through `clamp`: `x` below the range, above it, strictly inside, exactly at 
`lo`, and exactly at `hi`.

Add the five boundary cases to `suite_clamp clamp`: below, above, inside, at the 
lower bound, and at the upper bound. Use the supplied function and an interval 
with distinct bounds.
*)
open OUnit2

let suite_clamp clamp =
  "clamp"
  >::: [ 
        ( "below" >:: fun _ ->
          assert_equal
            ~printer:string_of_int
            0 (clamp 0 10 (-3)));
        ( "above" >:: fun _ ->
          assert_equal
            ~printer:string_of_int
            10 (clamp 0 10 25));
        ( "inside" >:: fun _ ->
          assert_equal
            ~printer:string_of_int
            5 (clamp 0 10 5));
        ( "at lower bound" >:: fun _ ->
          assert_equal
            ~printer:string_of_int
            0 (clamp 0 10 0));
        ( "at upper bound" >:: fun _ ->
          assert_equal
            ~printer:string_of_int
            10 (clamp 0 10 10));
  ]

(* reference implementation *)
let suite_clamp clamp =
  "clamp"
  >::: [
         ( "below" >:: fun _ ->
           assert_equal ~printer:string_of_int 0
             (clamp 0 10 (-5)) );
         ( "above" >:: fun _ ->
           assert_equal ~printer:string_of_int 10
             (clamp 0 10 99) );
         ( "inside" >:: fun _ ->
           assert_equal ~printer:string_of_int 7
             (clamp 0 10 7) );
         ( "at lo" >:: fun _ ->
           assert_equal ~printer:string_of_int 0
             (clamp 0 10 0) );
         ( "at hi" >:: fun _ ->
           assert_equal ~printer:string_of_int 10
             (clamp 0 10 10) );
       ]