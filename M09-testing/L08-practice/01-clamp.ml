(* 
Part 1: properties
*)

(* 
Problem 1: a property for `clamp`

`clamp lo hi x` forces x into the range `[lo, hi]`. Here it is:
*)
let clamp lo hi x =
  if x < lo then lo else if x > hi then hi else x

(* 
Write a property `prop_clamp clamp (lo, hi, x)` that captures the central 
guarantee: whatever `x` is, the result lies within `[lo, hi]`. The checker feeds 
it triples in which `lo <= hi` is already arranged, so you do not need a 
precondition.

Implement `prop_clamp : (int -> int -> int -> int) -> int * int * int -> bool`. 
Use the supplied `clamp` function; the checker also supplies faulty 
implementations that your property should reject.
*)
let prop_clamp clamp (lo, hi, x) =
  let res = clamp lo hi x in
  lo <= res && res <= hi
