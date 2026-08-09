(* 
Is it a power of two?
A positive integer is a power of two (1, 2, 4, 8, ...) exactly when repeatedly
halving it lands on 1 without ever passing through an odd number bigger than 1.
The recursion: `1` is a power of two (2^0); an even number is a power of two
iff its half is; everything else (zero, negatives, odd numbers above 1) is not.
*)
let rec is_power_of_two n =
	if n = 1 then true
	else if n <= 0 || n mod 2 = 1 then false
	else is_power_of_two (n / 2)
(*=> val is_power_of_two : int -> bool = <fun> *)

let _ = is_power_of_two 64
(*=> - : bool = true *)

let _ = is_power_of_two 96
(*=> - : bool = false *)

(* 
Three things to notice:
1. The function is already tail-recursive. No accumulator is needed.
2. Termination: `n/2 < n` whenever `n >= 2`. The argument strictly decreases
	toward the base cases, and the recursion is at most `log2 n` deep.
3. The order of tests matters. `1` is odd, so if the `n mod 2 = 1` test ran
	first, the function would return `false` on `1. 
*)