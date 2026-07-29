(* 
Define a function `four_step : int -> int` that, given input n, returns 
((n + 1) * 2 - 3) * 5. Use shadowing (rebind a single name x four times) so the 
code reads step by step.
*)
let four_step n =
	let n = n + 1 in
	let n = n * 2 in
	let n = n - 3 in
	let n = n * 5 in
	n
