(* 
Rewrite the power function with an accumulator so that it becomes tail-recursive:
	let rec power x n = if n = 0 then 1 else x * power x (n - 1)
*)
let power x n = 
	let rec go acc x n =
		if n = 0 then acc else go (x * acc) x (n - 1)
	in
	go 1 x n
(*=> val power : int -> int -> int = <fun> *)

