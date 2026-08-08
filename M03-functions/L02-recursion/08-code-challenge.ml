(* 
Write a recursive function `sum_list : int list -> int` that returns the sum of 
a list of integers. Empty list sums to 0.
*)
let rec sum_list xs = match xs with
	[] -> 0 | x :: rest -> x + sum_list rest
(*=> val sum_list : int list -> int = <fun> *)

let _ = sum_list [ 1; 2; 3; 4; 5 ]
(*=> - : int = 15 *)
