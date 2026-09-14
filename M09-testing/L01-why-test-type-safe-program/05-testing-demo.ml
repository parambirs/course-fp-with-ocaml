(* 
A tiny function we _think_ is right, with a small set of hand-written tests
that probe its behaviour.
*)

let max3 x y z =
  if x > y then if x > z then x else z
  else if y > z then y
  else z

let () =
  assert (max3 1 2 3 = 3);
  assert (max3 3 2 1 = 3);
  assert (max3 2 3 1 = 3);
  assert (max3 5 5 5 = 5);
  assert (max3 (-1) (-2) (-3) = -1);
  print_endline "max3 tests passed"

(* 
The five tests give us confidence, not proof. That is the deal that testing
makes: confidence, scaled by the cleverness with which you pick inputs.
*)
