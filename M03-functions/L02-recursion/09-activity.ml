(* 
Write a recursive function `count_up : int -> int -> unit` that prints each 
integer from `lo` up to `hi` (inclusive). What is the base case, and how does 
the recursive call differ from `count_down`?
*)
let rec count_up lo hi =
	if lo > hi then ()
	else begin
		print_endline (string_of_int lo);
		count_up (lo + 1) hi
	end
(*=> val count_up : int -> int -> unit = <fun> *)

let _ = count_up 5 10
(*=>
5
6
7
8
9
10
- : unit = ()
*)
