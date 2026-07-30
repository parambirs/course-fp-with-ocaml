(* 
Constrain a value to a given range. If the value is below the lower bound,
return the lower bound; if above the upper bound, return the upper bound;
otherwise return the value as-is.
*)
let clamp lo hi x =
	if x < lo then lo else if x > hi then hi else x
(*=> val clamp : 'a -> 'a -> 'a -> 'a = <fun> *)

let _ = clamp 0 10 7
(*=> - : int = 7 *)

let _ = clamp 0 10 (-3)
(*=> - : int = 0 *)

let _ = clamp 0 10 25
(*=> - : int = 10 *)
