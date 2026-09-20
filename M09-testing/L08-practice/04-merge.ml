(* 
Problem 4: cross-checking `merge` against a reference

`merge` combines two sorted lists into one sorted list:
*)
let rec merge xs ys =
  match (xs, ys) with
  | [], _ -> ys
  | _, [] -> xs
  | x :: xs', y :: ys' ->
      if x <= y then x :: merge xs' ys
      else y :: merge xs ys'

(* 
Instead of restating sortedness and the multiset property separately, use a 
**reference oracle**: for sorted inputs, `merge xs ys` should equal 
`List.sort compare (xs @ ys)`. Write `prop_merge merge (xs, ys)` that sorts both 
inputs, then compares `merge` against that oracle.

Implement `prop_merge : (int list -> int list -> int list) -> int list * int list 
-> bool`. Use the supplied `merge` function; the checker also supplies faulty 
implementations that your property should reject.
*)
let prop_merge merge (xs, ys) = 
  let xs' = List.sort compare xs in
  let ys' = List.sort compare ys in
  let res1 = merge xs' ys' in
  let res2 = List.sort compare (xs' @ ys') in
  res1 = res2

(* refernce solution *)
let prop_merge merge (xs, ys) =
  let xs = List.sort compare xs
  and ys = List.sort compare ys in
  merge xs ys = List.sort compare (xs @ ys)