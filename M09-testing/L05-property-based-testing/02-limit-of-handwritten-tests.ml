let rev xs =
  let rec go acc = function
    | [] -> acc
    | x :: rest -> go (x :: acc) rest
  in
  go [] xs

(* 
We write a unit-test suite for it:
*)
let () =
  assert (rev [] = []);
  assert (rev [ 1 ] = [ 1 ]);
  assert (rev [ 1; 2 ] = [ 2; 1 ]);
  assert (rev [ 1; 2; 3 ] = [ 3; 2; 1 ]);
  print_endline "rev tests passed"

(* 
Four cases. All pass. Are we done? Maybe. The implementation is right but we
tested it on four inputs whose answer was obvious to write by hand. We did not
test it on:
- a list of length 100,
- a list with duplicates,
- a list of strings (instead of `int`s),
- a list where every element is the same,
- a list whose elements are pairs.

In each of these, the function would have worked, but we did not _check_. The 
right step is not "write fifty more cases": there are infinitely many lists,
and you do not know which finite subset is representative. The right step is:
state a _property_ and let the library generate inputs.
*)

(* 
Properties: what should be true of `rev`?

A _property_ is a statement that should hold for _every_ input of some shape.
For `rev`, three obvious properties:
1. Involution: `rev (rev xs) = xs` for every list `xs`.
2. Length preservation: `List.length (rev xs) = List.length xs`.
3. Permutation: the multiset of elements is unchanged.

A key feature of properties is they often abstract over the answer. You do not
say "rev of `[1; 2; 3]` is `[3; 2; 1]`"; you say "rev is self-inverse".

The identity function preserves the multiset and is its own reverse, so it 
passes all three properties and is clearly not `rev`. What none of them mention
is _order_; a property that does, say relating `rev (x :: xs)` to `xs @ [x]`, is
what separates `rev` from the imposters. Properties constrain the behaviour;
they rarely characterise it, and noticing which behaviours slip through is part
of the craft.
*)

(* 
QCheck lets us write the involution property like this:
*)
let test_rev_involutive =
  QCheck.Test.make ~name:"rev is involutive" ~count:1000
    QCheck.(list int)
    (fun xs -> rev (rev xs) = xs)
(* 
- `QCheck.Test.make` is the constructor for a property-based test. It returns a
  `QCheck.Test.t` you can hand to the runner.
- `~name` is the display string in the output. Same role as name on an OUnit2 case.
- `~count` is how many random inputs to try. Default is 100.
- `QCheck.(list int)` is a _generator_: a recipe for producing random `int list`s.
  `QCheck.int` is a generator for random ints; `QCheck.list g` lifts a generator
  `g` over elements into a generator for lists of elements.
- `(fun xs -> ...)` is the _property_: a function that receives a generated
  input and returns a `bool`. `true` means the property held; `false` means it
  failed.
*)

(* 
To run the test:
*)
let _ =
  QCheck_runner.run_tests ~colors:false
    [ test_rev_involutive ]

(* 
In a `dune` project you would instead end the test file with the variant below,
which additionally parses command-line flags and exits with the right status
code. `QCheck_runner.run_tests_main` is the entry point; it parses CLI flags
(so you get `-v`, `-s` for seed, etc. for free) and prints results.
*)
let () =
  QCheck_runner.run_tests_main [test_rev_involutive]

(* 
When a property fails:

The report names the offender (the exact values vary with therandom seed):

      --- Failure ------------------------------------------------------

      Test every list is already sorted failed (66 shrink steps):

      [0; -1]

      failure (1 tests failed, 0 tests errored, ran 1 tests)

The failing input is printed, which is why a generator carries a _printer_
alongside the random producer.

The failed input is very small i.e. minimised (`[0; -1]`). The first unsorted 
list QCheck stumbled on was almost certainly much longer, but after "66 shrink
steps" it reported a two-element list, the smallest list that is not sorted. 
That minimisation step is called _shrinking_.
*)
let test_all_sorted =
  QCheck.Test.make ~name:"every list is already sorted"
    ~count:1000
    QCheck.(list int)
    (fun xs -> xs = List.sort compare xs)

let _ =
  QCheck_runner.run_tests ~colors:false [ test_all_sorted ]