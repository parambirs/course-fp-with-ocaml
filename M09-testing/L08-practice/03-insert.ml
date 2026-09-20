(* 
Problem 2: a property for `insert`

`insert x l` inserts `x` into an already-sorted list, keeping it sorted:
*)
let rec insert x l =
  match l with
  | [] -> [ x ]
  | y :: ys -> if x <= y then x :: l else y :: insert x ys

(* a helper you may use in your property *)
let rec is_sorted = function
  | [] | [ _ ] -> true
  | a :: (b :: _ as rest) -> a <= b && is_sorted rest

(* 
Write `prop_insert insert (x, xs)` that sorts `xs` first (so the precondition 
holds for any random `xs`), inserts `x`, and then checks two things: the result 
is sorted, and it is exactly one element longer than the input.

Implement `prop_insert : (int -> int list -> int list) -> int * int list -> bool`. 
Use the supplied `insert` function; the checker also supplies faulty 
implementations that your property should reject.
*)
let prop_insert insert (x, xs) = 
  let xs = List.sort compare xs in
  let res = insert x xs in
  is_sorted xs && is_sorted res && List.length res = List.length xs + 1

(* reference solution *)
let prop_insert insert (x, xs) =
  let sorted = List.sort compare xs in
  let result = insert x sorted in
  is_sorted result
  && List.length result = List.length sorted + 1
