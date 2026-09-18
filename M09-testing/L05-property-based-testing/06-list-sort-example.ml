(* 
A second example: `List.sort`

A function that returns the empty list on every input is "sorted" trivially. To
capture `List.sort` we need _two_ properties: the output is sorted, AND the
output is a permutation of the input.
*)
let is_sorted xs =
  let rec go = function
    | [] | [ _ ] -> true
    | a :: b :: rest -> a <= b && go (b :: rest)
  in
  go xs

let same_elements xs ys =
  let count x l = List.length (List.filter ((=) x) l) in
  List.length xs = List.length ys
  && List.for_all (fun x -> count x xs = count x ys) xs

let test_sort_sorted =
  QCheck.Test.make ~name:"sort produces a sorted list"
    QCheck.(list int)
    (fun xs -> is_sorted (List.sort compare xs))

let test_sort_permutation =
  QCheck.Test.make ~name:"sort preserves the multiset"
    QCheck.(list_small int)
    (fun xs -> same_elements (List.sort compare xs) xs)

let test_sort_length =
  QCheck.Test.make ~name:"sort preserves length"
    QCheck.(list int)
    (fun xs -> List.length (List.sort compare xs) = List.length xs)

(* 
The `same_elements` checker is quadratic, so the permutation test draws its
inputs from `QCheck.(list_small int)`, a variant of `list` that keeps the 
generated lists modest; `QCheck.(list int)` happily produces lists thousands
of elements long.

Three properties - each one would be satisfied by some wrong function, but a 
function that satisfies _all three_ is hard to write incorrectly.

All three pass against `List.sort`:
*)
let _ =
  QCheck_runner.run_tests ~colors:false
    [
      test_sort_sorted;
      test_sort_permutation;
      test_sort_length;
    ]

(* 
This is the _art_ of property-based testing: choosing a small set of properties
whose conjunction approximates the specification. For most data-structure
operations, three or four properties suffice. For more complex code (a parser,
a query planner), you might write a dozen. 
*)
