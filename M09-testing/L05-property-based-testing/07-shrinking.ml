(* 
Shrinking: finding the smallest counterexample

The most important feature of QCheck (and of QuickCheck more generally) is
_shrinking_. When the library finds an input that fails the property, it does
not just report "this 17-element list broke things". It actively tries to
_minimise_ the failing input. The result is the smallest failing input the
library can find, typically a one or two element list, which is far easier to
debug.

See this in action with a _deliberately buggy_ sort.
*)
let rec merge xs ys =
  match (xs, ys) with
  | [], l | l, [] -> l
  | x :: xs', y :: ys' ->
      if x <= y then x :: merge xs' ys
      else y :: merge xs ys'

let rec bad_sort = function
  | [] -> []
  (* missing case: | [x] -> [x] *)
  | xs ->
      let n = List.length xs / 2 in
      let left = List.filteri (fun i _ -> i < n) xs in
      let right = List.filteri (fun i _ -> i >= n) xs in
      merge (bad_sort left) (bad_sort right)

(* 
If `xs` has length 1, then `n = 0`, `left = []`, `right = xs`. So, `bad_sort [x]`
calls `bad_sort []` (returns `[]`) and `bad_sort [x]` (recurses), forever. 
*)
let test_bad_sort_sorted =
  QCheck.Test.make ~name:"bad_sort produces a sorted list"
    QCheck.(list int)
    (fun xs -> is_sorted (bad_sort xs))

let _ =
  QCheck_runner.run_tests ~colors:false
    [ test_bad_sort_sorted ]
(*=>
=== Error ======================================================================

Test bad_sort produces a sorted list errored on (33 shrink steps):

[0]

exception Stack overflow


================================================================================

failure (0 tests failed, 1 tests errored, ran 1 tests)
*)

(* 
The bug is _obvious_ now: "a single-element list overflows the stack". Without
shrinking, the original failing input would have been dozens of elements wide,
and the bug would have been buried in irrelevant noise. The shrinker is what
makes PBT _debuggable_.
*)

(* 
The shrinker is built into the library's generators. When you use `QCheck.(list int)`,
the resulting `arbitrary` value carries a shrinking strategy: drop elements,
replace elements with smaller ones. (A custom generator built with `QCheck.make`
is the exception: it carries _no_ shrinker unless you pass one.)
*)
