(* 
Write `is_prime : int -> bool` by trial division. Returns `true` if `n` is prime, 
`false` otherwise. Edge cases: `is_prime 0` and `is_prime 1` are `false`; 
`is_prime 2` is `true`. Use a _local_ helper that tries divisors `k = 2, 3, 4, ...`
and stops at `k * k > n` (no need to look past the square root).
*)
let is_prime n =
	if n = 0 || n = 1 then false
	else if n = 2 then true
	else
		let rec try_divisor k =
			if k * k > n then true
			else if n mod k = 0 then false
			else try_divisor (k+1)
		in 
		try_divisor 2
(*=> val is_prime : int -> bool = <fun> *)

let _ = is_prime 20
(* - : bool = false *)

let _ = is_prime 23
(* - : bool = true *)
