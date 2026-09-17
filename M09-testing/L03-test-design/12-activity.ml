(* 
`max3` has four paths (two nested conditionals). Provide four inputs, one per 
path, as a list of `(x, y, z)` triples. The hidden tests instrument max3's 
decisions and check that your set is path-complete.
*)
let max3 x y z =
  if x > y then if x > z then x else z
  else if y > z then y
  else z

(* One triple per path through max3, in any order. *)
let my_cases : (int * int * int) list = [
  (9, 5, 4);
  (5, 4, 9);
  (5, 9, 4);
  (4, 5, 9);
]
