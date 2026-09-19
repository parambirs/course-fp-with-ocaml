(* 
To see the hole mentioned in the previous file, seed a deliberate bug on the
unvisited path and run the five tests against the mutant:
*)
let max3_mutant x y z =
  if x > y then if x > z then x else 50 (* seeded bug *)
  else if y > z then y
  else z

let () = 
  assert (max3_mutant 1 2 3 = 3);
  assert (max3_mutant 3 2 1 = 3);
  assert (max3_mutant 2 3 1 = 3);
  assert (max3_mutant 5 5 5 = 5);
  assert (max3_mutant (-1) (-2) (-3) = -1);
  print_endline "all five tests pass on the mutant"

(* 
Green suite, absurd function:
*)
let _ = max3_mutant 2 1 3
(*=> - : int = 50 *)

(* 
Glass-box design repairs the hole mechanically: one representative input per
path.
*)
let max3 x y z =
  if x > y then if x > z then x else z
  else if y > z then y
  else z

let () =
  assert (max3 9 4 2 = 9);
  (* x > y, x > z: returns x *)
  assert (max3 5 3 8 = 8);
  (* x > y, x <= z: returns z *)
  assert (max3 2 6 1 = 6);
  (* x <= y, y > z: returns y *)
  assert (max3 2 6 9 = 9);
  (* x <= y, y <= z: returns z *)
  print_endline "path-complete for max3"

(* 
A test set that makes every path run is _path-complete_. 

The glass-box checklist generalises beyond `if`: every arm of every `match`,
the base case and the recursive case of every recursive function, and every
point that can raise.
*)
