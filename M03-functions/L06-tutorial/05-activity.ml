(* 
Sum of digits:
Write `sum_digits : int -> int` that returns the sum of the base-10 digits of a 
non-negative integer. Examples:
  sum_digits 0 = 0.
  sum_digits 9 = 9.
  sum_digits 12345 = 15.
*)
let rec sum_digits n = 
	if n = 0 then 0 else (n mod 10) + sum_digits (n / 10)
(*=> - : int -> int = <fun> *)

let _ = sum_digits 0
(*=> - : int = 0 *)

let _ = sum_digits 9
(*=> - : int = 9 *)

let _ = sum_digits 12345
(*=> - : int = 15 *)

(* 
Expand the function to handle negative inputs:
	sum_digits (-12) = 3
*)
let sum_digits n = 
	let rec go n = 
		if n = 0 then 0 else (n mod 10) + go (n / 10)
	in
	go (abs n)
(*=> val sum_digits : int -> int = <fun> *)

let _ = sum_digits (-12)
(*=> - : int = 3 *)
