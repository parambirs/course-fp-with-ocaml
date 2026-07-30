(* 
A year is a leap year if it is divisible by 4, _unless_ divisible by 100,
_unless again_ divisible by 400. So, 2000 is a leap year (divisible by 400),
1900 is not (divisible by 100 but not by 400).
*)
let is_leap y =
	(y mod 4 == 0 && y mod 100 <> 0) || (y mod 400 == 0)
(*=> val is_leap : int -> bool = <fun> *)

let _ = is_leap 2024
(*=> - : bool = true *)

let _ = is_leap 2025
(*=> - : bool = false *)

let _ = is_leap 1900
(*=> - : bool = false *)

let _ = is_leap 2000
(*=> - : bool = true *)
