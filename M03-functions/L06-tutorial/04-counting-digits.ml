(* 
The number of digits in a non-negative integer is the number of times you can
divide it by 10 before reaching zero:
*)
let rec count_digits n =
	if n < 10 then 1 else 1 + count_digits (n / 10)
(*=> val count_digits : int -> int = <fun> *)

let _ = count_digits 12345
(*=> - : int = 5 *)

(* 
Negative inputs misbehave:
*)
let _ = count_digits (-12345)
(*=> - : int = 1 *)

(* 
Fix with a wrapper:
*)
let count_digits n =
	let rec go n = if n < 10 then 1 else 1 + go (n / 10) 
	in
	go (abs n)
(*=> val count_digits : int -> int = <fun> *)

let _ = count_digits (-12345)
(*=> - : int = 5 *)
