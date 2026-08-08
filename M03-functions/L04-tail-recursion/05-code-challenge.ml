(* 
Write a tail-recursive `sum_of_squares : int -> int` that returns `1*1 + 2*2 + 
... + n*n` for non-negative `n`. `sum_of_squares 0 = 0`.
*)
let sum_of_squares n =
	let rec go acc n =
		if n = 0 then acc else go (n * n + acc) (n - 1)
	in 
	go 0 n
(*=> val sum_of_squares : int -> int = <fun> *)

(*=>
# sum_of_squares 5;;
- : int = 55
*)
