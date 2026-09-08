(*
Problem 5: prefix_sums_in_place
-------------------------------
 
Write a function

    prefix_sums_in_place : int array -> unit

that replaces each element with the sum of all elements up to and including it, 
in _place_, in a single left-to-right pass. For example, `[|1; 2; 3; 4|]` 
becomes `[|1; 3; 6; 10|]`. The empty array and singleton arrays are unchanged.
*)
let prefix_sums_in_place a = 
  let total = ref 0 in
  for i = 0 to Array.length a - 1 do
    a.(i) <- a.(i) + !total;
    total := a.(i)
  done

(* reference solution *)
let prefix_sums_in_place a =
  for i = 1 to Array.length a - 1 do
    a.(i) <- a.(i) + a.(i - 1)
  done

let a = [|1; 2; 3; 4|]

let _ = prefix_sums_in_place a; a
(*=> - : int array = [|1; 3; 6; 10|] *)
