(* 
Part 1 : mutability
*)

(* 
Problem 1: sum_ref
------------------

Write a function

    sum_ref : int list -> int

that sums a list using a single mutable accumulator and `List.iter`, _not_ 
recursion and _not_ `List.fold_left`. The point is to practise the ref idiom: 
allocate a cell, mutate it in a loop, read it out at the end.
*)
let sum_ref xs = 
  let sum = ref 0 in
  List.iter (fun x -> sum := !sum + x) xs;
  !sum

let _ = sum_ref [1; 2; 3; 4; 5]
(*=> - : int = 15 *)
